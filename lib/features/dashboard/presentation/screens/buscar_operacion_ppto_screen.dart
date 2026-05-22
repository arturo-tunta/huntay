import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/entities/pago_proyectado_operacion_entity.dart';
import '../bloc/buscar_operacion_ppto_bloc.dart';
import '../bloc/buscar_operacion_ppto_event.dart';
import '../bloc/buscar_operacion_ppto_state.dart';

class BuscarOperacionPptoScreen extends StatelessWidget {
  const BuscarOperacionPptoScreen({super.key, required this.repository});

  final DashboardRepositoryImpl repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BuscarOperacionPptoBloc(repository: repository)
        ..add(const BuscarOperacionPptoLoadRequested()),
      child: const _BuscarOperacionPptoView(),
    );
  }
}

class _BuscarOperacionPptoView extends StatefulWidget {
  const _BuscarOperacionPptoView();

  @override
  State<_BuscarOperacionPptoView> createState() => _BuscarOperacionPptoViewState();
}

class _BuscarOperacionPptoViewState extends State<_BuscarOperacionPptoView> {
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
      backgroundColor: const Color(0xFFF7F7F7),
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
                      'Lista de operaciones',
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
                onChanged: (value) => context
                    .read<BuscarOperacionPptoBloc>()
                    .add(BuscarOperacionPptoQueryChanged(value)),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<BuscarOperacionPptoBloc, BuscarOperacionPptoState>(
                  builder: (context, state) {
                    if (state is BuscarOperacionPptoInitial || state is BuscarOperacionPptoLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE1251B),
                          strokeWidth: 2.5,
                        ),
                      );
                    }

                    if (state is BuscarOperacionPptoError) {
                      return Center(
                        child: Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            color: Color(0xFF616161),
                          ),
                        ),
                      );
                    }

                    final loaded = state as BuscarOperacionPptoLoaded;
                    if (loaded.filtered.isEmpty) {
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
                      itemCount: loaded.filtered.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = loaded.filtered[index];
                        return _OperacionItem(
                          item: item,
                          onTap: () => Navigator.of(context).pop(item),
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

class _OperacionItem extends StatelessWidget {
  const _OperacionItem({required this.item, required this.onTap});

  final PagoProyectadoOperacionEntity item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          item.nombreOperacion,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF444444),
          ),
        ),
      ),
    );
  }
}

