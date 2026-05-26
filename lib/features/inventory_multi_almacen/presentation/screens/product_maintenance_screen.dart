import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_bottom_sheet.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/inventory_category_entity.dart';
import '../../domain/entities/inventory_product_entity.dart';
import '../../domain/entities/inventory_stock_entity.dart';
import '../bloc/inventory_catalog_bloc.dart';
import '../bloc/inventory_catalog_event.dart';
import '../bloc/inventory_catalog_state.dart';

class ProductMaintenanceScreen extends StatefulWidget {
  const ProductMaintenanceScreen({super.key, this.product});

  final InventoryProductEntity? product;

  @override
  State<ProductMaintenanceScreen> createState() => _ProductMaintenanceScreenState();
}

class _ProductMaintenanceScreenState extends State<ProductMaintenanceScreen> {
  late final TextEditingController _skuController;
  late final TextEditingController _nameController;
  late final TextEditingController _photoController;
  late final TextEditingController _categoryController;
  late final TextEditingController _igvController;
  late final TextEditingController _unitController;
  late bool _active;
  String? _selectedCategoryId;
  String? _selectedCategoryLabel;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    _skuController = TextEditingController(text: product?.codigoSkuProducto ?? '');
    _nameController = TextEditingController(text: product?.nombreComercialProducto ?? '');
    _photoController = TextEditingController(text: product?.urlFotoProducto ?? '');
    _categoryController = TextEditingController();
    _igvController = TextEditingController(text: product?.tipoImpuestoIgv ?? 'GRAVADO');
    _unitController = TextEditingController(text: product?.unidadMedidaVenta ?? 'UND');
    _active = product?.estadoProductoActivo ?? true;
  }

  @override
  void dispose() {
    _skuController.dispose();
    _nameController.dispose();
    _photoController.dispose();
    _categoryController.dispose();
    _igvController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InventoryCatalogBloc, InventoryCatalogState>(
      listenWhen: (previous, current) => previous.status != current.status && current.status == InventoryCatalogStatus.loaded,
      listener: (context, state) {
        if (state.message != null) {
          HuntaySnackbar.success(title: 'Listo', description: state.message!).show(context);
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        final isSaving = state.status == InventoryCatalogStatus.saving;
        final categories = state.categories;
        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Color(0xFFE1251B)),
                      ),
                      Expanded(
                        child: Text(
                          widget.product?.nombreComercialProducto ?? 'Nuevo producto',
                          style: const TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeTitle,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF212121),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: HuntayTextField.search(
                          hintText: 'Código',
                          controller: _skuController,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: HuntayTextField.dropdown(
                          hintText: 'Categoría',
                          controller: _categoryController,
                          onTap: () => _pickCategory(context, categories),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  HuntayTextField(
                    hintText: 'Nombre del producto o servicio',
                    controller: _nameController,
                    prefixIcon: Icons.inventory_2_outlined,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: HuntayTextField.dropdown(
                          hintText: 'Tipo IGV',
                          controller: _igvController,
                          onTap: () => _pickSimple(context, 'Tipo IGV', const ['GRAVADO', 'EXONERADO', 'INAFECTO'], _igvController),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: HuntayTextField.dropdown(
                          hintText: 'Unidad de medida',
                          controller: _unitController,
                          onTap: () => _pickSimple(context, 'Unidad de medida', const ['UND', 'CJ', 'KG', 'LT'], _unitController),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  HuntayTextField.attachment(
                    hintText: 'Asignar foto del producto',
                    onTap: () {},
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Estado de producto',
                        style: TextStyle(
                          fontFamily: HuntayTypography.fontFamily,
                          fontSize: HuntayTypography.sizeBase,
                          color: Color(0xFF222222),
                        ),
                      ),
                      HuntaySwitch(
                        value: _active,
                        onChanged: (value) => setState(() => _active = value),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: isSaving
                        ? const CircularProgressIndicator(color: Color(0xFFE1251B), strokeWidth: 2.5)
                        : HuntayButton.primary(
                            text: 'Guardar',
                            onPressed: () => _save(context, state),
                          ),
                  ),
                  const SizedBox(height: 16),
                  if (state.stores.isNotEmpty) ...[
                    const Text(
                      'Asignación por almacén',
                      style: TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeBase,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...state.stores.map((store) => _StoreCard(storeName: store.nombreAlmacenSucursal)),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickCategory(BuildContext context, List<InventoryCategoryEntity> categories) async {
    final selected = await HuntayBottomSheet.showSimpleList(
      context,
      title: 'Seleccione categoría',
      items: categories.map((e) => e.nombreCategoria).toList(),
    );
    if (selected == null || !mounted) return;
    final category = categories.firstWhere((item) => item.nombreCategoria == selected);
    setState(() {
      _selectedCategoryId = category.idCategoriaProducto;
      _selectedCategoryLabel = category.nombreCategoria;
      _categoryController.text = category.nombreCategoria;
    });
  }

  Future<void> _pickSimple(
    BuildContext context,
    String title,
    List<String> options,
    TextEditingController controller,
  ) async {
    final selected = await HuntayBottomSheet.showSimpleList(context, title: title, items: options);
    if (selected == null || !mounted) return;
    setState(() => controller.text = selected);
  }

  void _save(BuildContext context, InventoryCatalogState state) {
    final categoryId = _selectedCategoryId ?? (widget.product?.idCategoriaProducto ?? (state.categories.isNotEmpty ? state.categories.first.idCategoriaProducto : 'cat-temp'));
    final stock = state.stores
        .map(
          (store) => InventoryStockEntity(
            idAlmacenSucursal: store.idAlmacenSucursal,
            nombreAlmacenSucursal: store.nombreAlmacenSucursal,
            montoCostoUnitario: 0.95,
            montoPrecioVenta: 15.50,
            cantidadStockActual: 0,
            cantidadStockMinimoAlerta: 0,
          ),
        )
        .toList();

    final product = InventoryProductEntity(
      idProductoBase: widget.product?.idProductoBase ?? 'prod-${DateTime.now().millisecondsSinceEpoch}',
      codigoSkuProducto: _skuController.text.trim(),
      idCategoriaProducto: categoryId,
      tipoItemProductoOServicio: 'PRODUCTO',
      nombreComercialProducto: _nameController.text.trim(),
      tipoImpuestoIgv: _igvController.text.trim(),
      unidadMedidaVenta: _unitController.text.trim(),
      urlFotoProducto: _photoController.text.trim(),
      estadoProductoActivo: _active,
      stockPorAlmacen: stock,
    );

    context.read<InventoryCatalogBloc>().add(InventoryProductSaveRequested(product));
  }
}

class _StoreCard extends StatelessWidget {
  const _StoreCard({required this.storeName});

  final String storeName;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: Text(
        storeName,
        style: const TextStyle(
          fontFamily: HuntayTypography.fontFamily,
          fontSize: HuntayTypography.sizeBase,
          color: Color(0xFF333333),
        ),
      ),
    );
  }
}

