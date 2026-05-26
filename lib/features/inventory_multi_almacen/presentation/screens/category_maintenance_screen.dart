import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/inventory_category_entity.dart';
import '../bloc/inventory_catalog_bloc.dart';
import '../bloc/inventory_catalog_event.dart';
import '../bloc/inventory_catalog_state.dart';

class CategoryMaintenanceScreen extends StatefulWidget {
  const CategoryMaintenanceScreen({super.key, this.category});

  final InventoryCategoryEntity? category;

  @override
  State<CategoryMaintenanceScreen> createState() => _CategoryMaintenanceScreenState();
}

class _CategoryMaintenanceScreenState extends State<CategoryMaintenanceScreen> {
  late final TextEditingController _codeController;
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _accountController;
  late bool _active;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(text: widget.category?.codigoCategoria ?? '');
    _nameController = TextEditingController(text: widget.category?.nombreCategoria ?? '');
    _descriptionController = TextEditingController(text: widget.category?.descripcionCategoria ?? '');
    _accountController = TextEditingController(text: widget.category?.idCuentaContableAsociada ?? '');
    _active = widget.category?.estadoCategoriaActiva ?? true;
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _accountController.dispose();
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
                        icon: const Icon(Icons.arrow_back, color: Color(0xFFE1251B)),
                      ),
                      Expanded(
                        child: Text(
                          widget.category?.nombreCategoria ?? 'Nueva categoría',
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
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: HuntayTextField.search(
                          hintText: 'Código',
                          controller: _codeController,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: HuntayTextField.search(
                          hintText: 'Nombre de categoría',
                          controller: _nameController,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  HuntayTextField.textarea(
                    hintText: 'Descripción',
                    controller: _descriptionController,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: HuntayTextField.search(
                          hintText: 'Cód. cuenta contable',
                          controller: _accountController,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Row(
                        children: [
                          const Text(
                            'Estado de categoría',
                            style: TextStyle(
                              fontFamily: HuntayTypography.fontFamily,
                              fontSize: HuntayTypography.sizeBase,
                              color: Color(0xFF222222),
                            ),
                          ),
                          const SizedBox(width: 8),
                          HuntaySwitch(
                            value: _active,
                            onChanged: (value) => setState(() => _active = value),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Center(
                    child: isSaving
                        ? const CircularProgressIndicator(color: Color(0xFFE1251B), strokeWidth: 2.5)
                        : HuntayButton.primary(
                            text: 'Guardar',
                            onPressed: () => _save(context),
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

  void _save(BuildContext context) {
    final category = InventoryCategoryEntity(
      idCategoriaProducto: widget.category?.idCategoriaProducto ?? 'cat-${DateTime.now().millisecondsSinceEpoch}',
      codigoCategoria: _codeController.text.trim(),
      nombreCategoria: _nameController.text.trim(),
      descripcionCategoria: _descriptionController.text.trim(),
      idCuentaContableAsociada: _accountController.text.trim(),
      estadoCategoriaActiva: _active,
    );
    context.read<InventoryCatalogBloc>().add(InventoryCategorySaveRequested(category));
  }
}

