import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_bottom_sheet.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/repositories/inventory_repository_impl.dart';
import '../../domain/entities/inventory_category_entity.dart';
import '../../domain/entities/inventory_product_entity.dart';
import '../../domain/usecases/load_inventory_catalog_usecase.dart';
import '../../domain/usecases/save_inventory_category_usecase.dart';
import '../../domain/usecases/save_inventory_product_usecase.dart';
import '../bloc/inventory_catalog_bloc.dart';
import '../bloc/inventory_catalog_event.dart';
import '../bloc/inventory_catalog_state.dart';
import 'category_maintenance_screen.dart';
import 'product_maintenance_screen.dart';

class InventoryProductListScreen extends StatelessWidget {
  const InventoryProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = InventoryRepositoryImpl();
    return BlocProvider(
      create: (_) => InventoryCatalogBloc(
        loadCatalog: LoadInventoryCatalogUsecase(repo),
        saveCategory: SaveInventoryCategoryUsecase(repo),
        saveProduct: SaveInventoryProductUsecase(repo),
      )..add(const InventoryCatalogRequested()),
      child: const _InventoryProductListView(),
    );
  }
}

class _InventoryProductListView extends StatefulWidget {
  const _InventoryProductListView();

  @override
  State<_InventoryProductListView> createState() => _InventoryProductListViewState();
}

class _InventoryProductListViewState extends State<_InventoryProductListView> {
  final _searchController = TextEditingController();
  String _selectedCategoryLabel = 'Todas las categorías';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InventoryCatalogBloc, InventoryCatalogState>(
      listenWhen: (previous, current) => previous.message != current.message && current.message != null,
      listener: (context, state) {
        if (state.status == InventoryCatalogStatus.failure && state.message != null) {
          HuntaySnackbar.error(title: 'Error', description: state.message!).show(context);
        } else if (state.message != null && state.status == InventoryCatalogStatus.loaded) {
          HuntaySnackbar.success(title: 'Listo', description: state.message!).show(context);
        }
      },
      builder: (context, state) {
        if (state.status == InventoryCatalogStatus.initial || state.status == InventoryCatalogStatus.loading) {
          return const Scaffold(
            backgroundColor: Color(0xFFF6F6F6),
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFFE1251B),
                strokeWidth: 2.5,
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Color(0xFFE1251B), size: 22),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Producto',
                        style: TextStyle(
                          fontFamily: HuntayTypography.fontFamily,
                          fontSize: HuntayTypography.sizeTitle,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF212121),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: HuntayTextField.search(
                          hintText: 'Nombre',
                          controller: _searchController,
                          onChanged: (value) => context
                              .read<InventoryCatalogBloc>()
                              .add(InventoryCatalogQueryChanged(value)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () => _showCategoryFilter(context, state),
                        icon: const Icon(Icons.tune, color: Color(0xFFE1251B)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Filtro: $_selectedCategoryLabel',
                    style: const TextStyle(
                      fontFamily: HuntayTypography.fontFamily,
                      fontSize: HuntayTypography.sizeBase,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      HuntayButton.secondary(
                        text: 'Nueva categoría',
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<InventoryCatalogBloc>(),
                                child: const CategoryMaintenanceScreen(),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                      HuntayButton.primary(
                        text: 'Agregar nuevo producto',
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<InventoryCatalogBloc>(),
                                child: const ProductMaintenanceScreen(),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: state.products.isEmpty
                        ? const Center(
                            child: Text(
                              'No hay productos para mostrar',
                              style: TextStyle(
                                fontFamily: HuntayTypography.fontFamily,
                                fontSize: HuntayTypography.sizeBase,
                                color: Color(0xFF777777),
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount: state.products.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final product = state.products[index];
                              final category = state.categories.firstWhere(
                                (c) => c.idCategoriaProducto == product.idCategoriaProducto,
                                orElse: () => InventoryCategoryEntity(
                                  idCategoriaProducto: product.idCategoriaProducto,
                                  codigoCategoria: 'N/A',
                                  nombreCategoria: 'Sin categoría',
                                  descripcionCategoria: '',
                                  idCuentaContableAsociada: '',
                                  estadoCategoriaActiva: true,
                                ),
                              );
                              return _ProductCard(
                                product: product,
                                categoryLabel: category.nombreCategoria,
                                onEdit: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider.value(
                                        value: context.read<InventoryCatalogBloc>(),
                                        child: ProductMaintenanceScreen(product: product),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _showCategoryFilter(
    BuildContext context,
    InventoryCatalogState state,
  ) async {
    final options = <String>['Todas las categorías', ...state.categories.map((e) => e.nombreCategoria)];
    final selected = await HuntayBottomSheet.showSimpleList(
      context,
      title: 'Filtrar por categoría',
      items: options,
    );
    if (selected == null || !context.mounted) return;

    if (selected == 'Todas las categorías') {
      setState(() => _selectedCategoryLabel = 'Todas las categorías');
      context.read<InventoryCatalogBloc>().add(const InventoryCatalogCategoryChanged(null));
      return;
    }

    final category = state.categories.firstWhere((item) => item.nombreCategoria == selected);
    setState(() => _selectedCategoryLabel = category.nombreCategoria);
    context.read<InventoryCatalogBloc>().add(
          InventoryCatalogCategoryChanged(category.idCategoriaProducto),
        );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.categoryLabel,
    required this.onEdit,
  });

  final InventoryProductEntity product;
  final String categoryLabel;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE6E6E6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.nombreComercialProducto,
                      style: const TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeBase,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF202020),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${product.codigoSkuProducto} • $categoryLabel',
                      style: const TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeBase,
                        color: Color(0xFF6F6F6F),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, color: Color(0xFFE1251B)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Row(
            children: [
              Expanded(
                child: Text('Almacén', style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF7A7A7A))),
              ),
              SizedBox(width: 8),
              SizedBox(width: 64, child: Text('Costo', textAlign: TextAlign.right, style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF7A7A7A)))),
              SizedBox(width: 8),
              SizedBox(width: 64, child: Text('P. venta', textAlign: TextAlign.right, style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF7A7A7A)))),
              SizedBox(width: 8),
              SizedBox(width: 56, child: Text('Cant.', textAlign: TextAlign.right, style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF7A7A7A)))),
            ],
          ),
          const SizedBox(height: 6),
          ...product.stockPorAlmacen.map<Widget>((stock) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      stock.nombreAlmacenSucursal,
                      style: const TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeBase,
                        color: Color(0xFF444444),
                      ),
                    ),
                  ),
                  SizedBox(width: 8, child: Text(stock.montoCostoUnitario.toStringAsFixed(2), textAlign: TextAlign.right, style: const TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF444444)))),
                  SizedBox(width: 8, child: Text(stock.montoPrecioVenta.toStringAsFixed(2), textAlign: TextAlign.right, style: const TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF444444)))),
                  SizedBox(width: 56, child: Text(stock.cantidadStockActual.toString(), textAlign: TextAlign.right, style: const TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF444444)))),
                ],
              ),
            );
          }),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              product.estadoProductoActivo ? 'Activo' : 'Inactivo',
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                color: Color(0xFFE1251B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


