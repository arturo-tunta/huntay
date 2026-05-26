import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../data/repositories/inventory_repository_impl.dart';
import '../../domain/entities/inventory_category_entity.dart';
import '../../domain/usecases/load_inventory_catalog_usecase.dart';
import '../../domain/usecases/save_inventory_category_usecase.dart';
import '../../domain/usecases/save_inventory_product_usecase.dart';
import '../bloc/inventory_catalog_bloc.dart';
import '../bloc/inventory_catalog_event.dart';
import '../bloc/inventory_catalog_state.dart';
import 'category_maintenance_screen.dart';

class DottedDivider extends StatelessWidget {
  const DottedDivider({super.key, this.color = const Color(0xFFDDDDDD), this.strokeWidth = 1.0, this.dashWidth = 3.0, this.dashSpace = 3.0});
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
        return Flex(
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: strokeWidth,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
        );
      },
    );
  }
}

class CategoryListScreen extends StatelessWidget {
  const CategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = InventoryRepositoryImpl();
    return BlocProvider(
      create: (_) => InventoryCatalogBloc(
        loadCatalog: LoadInventoryCatalogUsecase(repo),
        saveCategory: SaveInventoryCategoryUsecase(repo),
        saveProduct: SaveInventoryProductUsecase(repo),
      )..add(const InventoryCatalogRequested()),
      child: const _CategoryListView(),
    );
  }
}

class _CategoryListView extends StatelessWidget {
  const _CategoryListView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InventoryCatalogBloc, InventoryCatalogState>(
      listener: (context, state) {
        if (state.status == InventoryCatalogStatus.failure && state.message != null) {
          HuntaySnackbar.error(title: 'Error', description: state.message!).show(context);
        }
      },
      builder: (context, state) {
        if (state.status == InventoryCatalogStatus.initial || state.status == InventoryCatalogStatus.loading) {
          return const Scaffold(
            backgroundColor: Color(0xFFF6F6F6),
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFFE1251B), strokeWidth: 2.5),
            ),
          );
        }

        final categories = state.categories;

        return Scaffold(
          backgroundColor: const Color(0xFFFFFFFF),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(26, 24, 26, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header (title + add button)
                  Row(
                    children: [
                      const Text(
                        'Categoría',
                        style: TextStyle(
                          fontFamily: HuntayTypography.fontFamily,
                          fontSize: 22, // Prototype looks slightly bigger than 13
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerRight,
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<InventoryCatalogBloc>(),
                              child: const CategoryMaintenanceScreen(),
                            ),
                          ));
                        },
                        icon: const Icon(Icons.add, color: Color(0xFFE1251B), size: 28),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Labels row similar to prototype
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: const [
                        SizedBox(width: 70, child: Text('Código', style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, fontWeight: FontWeight.w600, color: Color(0xFF555555)))),
                        Expanded(child: Text('Nombre categoría', style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, fontWeight: FontWeight.w600, color: Color(0xFF555555)))),
                        SizedBox(width: 130, child: Text('Cód. cuenta contable', textAlign: TextAlign.right, style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, fontWeight: FontWeight.w600, color: Color(0xFF555555)))),
                      ],
                    ),
                  ),

                  const SizedBox(height: 2),
                  const DottedDivider(),
                  const SizedBox(height: 14),

                  Expanded(
                    child: categories.isEmpty
                        ? Center(
                            child: InkWell(
                              highlightColor: Colors.transparent,
                              splashColor: Colors.transparent,
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) => BlocProvider.value(
                                    value: context.read<InventoryCatalogBloc>(),
                                    child: const CategoryMaintenanceScreen(),
                                  ),
                                ));
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(Icons.add, size: 20, color: Color(0xFF555555)),
                                  SizedBox(width: 8),
                                  Text('Agregar categoría', style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF555555))),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount: categories.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 4),
                            itemBuilder: (context, index) {
                              final cat = categories[index];
                              return Dismissible(
                                key: ValueKey(cat.idCategoriaProducto),
                                direction: DismissDirection.endToStart,
                                confirmDismiss: (direction) async {
                                  final result = await showDialog<bool>(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: const Text('Desactivar'),
                                      content: const Text('¿Desea desactivar esta categoría?'),
                                      actions: [
                                        TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancelar')),
                                        TextButton(
                                          onPressed: () => Navigator.of(ctx).pop(true),
                                          child: const Text('Desactivar', style: TextStyle(color: Color(0xFFE1251B))),
                                        ),
                                      ],
                                    ),
                                  );

                                  if (result == true) {
                                    // dispatch deactivate
                                    context.read<InventoryCatalogBloc>().add(
                                          InventoryCategorySaveRequested(
                                            cat.copyWith(estadoCategoriaActiva: false),
                                          ),
                                        );
                                    HuntaySnackbar.success(title: 'Categoría', description: 'Categoría desactivada').show(context);
                                  }
                                  
                                  // Retornamos SIEMPRE false para que el elemento no intente ser eliminado del árbol de widgets.
                                  // Solo queremos cambiar su estado a inactivo, pero que siga en la lista.
                                  return false;
                                },
                                background: Container(color: Colors.transparent),
                                secondaryBackground: Container(
                                  color: const Color(0xFFFDECEA),
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.only(right: 16),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(Icons.delete_outline, color: Color(0xFFE1251B), size: 20),
                                      SizedBox(width: 6),
                                      Text('Desactivar', style: TextStyle(color: Color(0xFFE1251B), fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase)),
                                    ],
                                  ),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (_) => BlocProvider.value(
                                        value: context.read<InventoryCatalogBloc>(),
                                        child: CategoryMaintenanceScreen(category: cat),
                                      ),
                                    ));
                                  },
                                  child: _CategoryRow(category: cat),
                                ),
                              );
                            },
                          ),
                  ),
                  
                  if (categories.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 24, bottom: 24),
                      child: Center(
                        child: InkWell(
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<InventoryCatalogBloc>(),
                                child: const CategoryMaintenanceScreen(),
                              ),
                            ));
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.add, size: 20, color: Color(0xFF555555)),
                              SizedBox(width: 8),
                              Text('Agregar categoría', style: TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF555555))),
                            ],
                          ),
                        ),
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
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.category});

  final InventoryCategoryEntity category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 70,
            child: Text(
              category.codigoCategoria,
              style: const TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF444444)),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                // colored indicator
                Container(
                  width: 5,
                  height: 14,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: category.estadoCategoriaActiva ? const Color(0xFFC7E5C3) : const Color(0xFFF8CCCB),
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
                Expanded(
                  child: Text(
                    category.nombreCategoria,
                    style: const TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF444444)),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 130,
            child: Text(
              category.idCuentaContableAsociada,
              textAlign: TextAlign.right,
              style: const TextStyle(fontFamily: HuntayTypography.fontFamily, fontSize: HuntayTypography.sizeBase, color: Color(0xFF444444)),
            ),
          ),
        ],
      ),
    );
  }
}
