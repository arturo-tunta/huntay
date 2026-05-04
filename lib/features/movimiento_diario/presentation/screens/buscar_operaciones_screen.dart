import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/operacion_caja_entity.dart';
import '../bloc/buscar_operaciones_bloc.dart';
import '../bloc/buscar_operaciones_event.dart';
import '../bloc/buscar_operaciones_state.dart';

class BuscarOperacionesScreen extends StatelessWidget {
  const BuscarOperacionesScreen({
    super.key,
    required this.operaciones,
    this.selectedOperacionId,
  });

  final List<OperacionCajaEntity> operaciones;
  final String? selectedOperacionId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BuscarOperacionesBloc(
        operaciones: operaciones,
        selectedOperacionId: selectedOperacionId,
      ),
      child: const _BuscarOperacionesView(),
    );
  }
}

class _BuscarOperacionesView extends StatefulWidget {
  const _BuscarOperacionesView();

  @override
  State<_BuscarOperacionesView> createState() => _BuscarOperacionesViewState();
}

class _BuscarOperacionesViewState extends State<_BuscarOperacionesView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Buscar operaciones',
                      style: TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeTitle,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF212121),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Color(0xFF222222), size: 22),
                    splashRadius: 20,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              HuntayTextField.search(
                controller: _searchController,
                hintText: 'Ingrese un nombre y seleccione',
                onChanged: (value) {
                  context
                      .read<BuscarOperacionesBloc>()
                      .add(BuscarOperacionesQueryChanged(value));
                },
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<BuscarOperacionesBloc, BuscarOperacionesState>(
                  builder: (context, state) {
                    if (state.filtered.isEmpty) {
                      return const Center(
                        child: Text(
                          'No se encontraron operaciones',
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            color: Color(0xFF757575),
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: state.filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = state.filtered[index];
                        final isSelected = item.idOperacionCaja == state.selectedOperacionId;

                        return InkWell(
                          onTap: () => Navigator.of(context).pop(item),
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.nombreOperacionCaja,
                                    style: TextStyle(
                                      fontFamily: HuntayTypography.fontFamily,
                                      fontSize: HuntayTypography.sizeBase,
                                      fontWeight: FontWeight.w400,
                                      color: isSelected
                                          ? const Color(0xFFE1251B)
                                          : const Color(0xFF444444),
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(
                                    Icons.check_circle_outline,
                                    size: 16,
                                    color: Color(0xFFE1251B),
                                  ),
                              ],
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
  }
}

