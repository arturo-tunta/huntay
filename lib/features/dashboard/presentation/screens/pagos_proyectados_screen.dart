import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/entities/pago_proyectado_item_entity.dart';
import '../bloc/pagos_proyectados_bloc.dart';
import '../bloc/pagos_proyectados_event.dart';
import '../bloc/pagos_proyectados_state.dart';
import 'package:huntay/features/dashboard/presentation/screens/pago_proyectado_detalle_screen.dart';

class PagosProyectadosScreen extends StatelessWidget {
  const PagosProyectadosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = DashboardRepositoryImpl();
    return BlocProvider(
      create: (_) => PagosProyectadosBloc(repository: repo)
        ..add(const PagosProyectadosLoadRequested()),
      child: const _PagosProyectadosView(),
    );
  }
}

class _PagosProyectadosView extends StatelessWidget {
  const _PagosProyectadosView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PagosProyectadosBloc, PagosProyectadosState>(
      listener: (context, state) {
        if (state is PagosProyectadosError) {
          HuntaySnackbar.error(
            title: 'Error',
            description: state.message,
          ).show(context);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF7F7F7),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Pagos proyectados',
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeTitle,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF212121),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.add, color: Color(0xFFE1251B), size: 28),
                        splashRadius: 20,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minHeight: 24, minWidth: 24),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: Color(0xFF222222), size: 22),
                        splashRadius: 20,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minHeight: 24, minWidth: 24),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: _buildBody(context, state),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: TextButton.icon(
                      onPressed: () async => _openDetalle(context),
                      icon: const Icon(Icons.add, color: Color(0xFF333333), size: 22),
                      label: const Text(
                        'Agregar pagos proyectados',
                        style: TextStyle(
                          fontFamily: HuntayTypography.fontFamily,
                          fontSize: HuntayTypography.sizeBase,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF333333),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const _DashboardBottomBar(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PagosProyectadosState state) {
    if (state is PagosProyectadosInitial || state is PagosProyectadosLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE1251B),
          strokeWidth: 2.5,
        ),
      );
    }

    if (state is PagosProyectadosError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                color: Color(0xFF616161),
              ),
            ),
            const SizedBox(height: 14),
            TextButton.icon(
              onPressed: () => context
                  .read<PagosProyectadosBloc>()
                  .add(const PagosProyectadosLoadRequested()),
              icon: const Icon(Icons.refresh, color: Color(0xFFE1251B)),
              label: const Text(
                'Reintentar',
                style: TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeBase,
                  color: Color(0xFFE1251B),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final loaded = state as PagosProyectadosLoaded;

    if (loaded.items.isEmpty) {
      return const Center(
        child: Text(
          'No hay pagos proyectados disponibles',
          style: TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF757575),
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: loaded.items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = loaded.items[index];
        return _PagoCard(
          item: item,
          onTap: () => _openDetalle(context, idPagoProyectado: item.idPagoProyectado),
        );
      },
    );
  }

  void _openDetalle(BuildContext context, {String? idPagoProyectado}) {
    final repo = DashboardRepositoryImpl();
    Navigator.of(context)
        .push<bool>(
      MaterialPageRoute(
        builder: (_) => PagoProyectadoDetalleScreen(
          repository: repo,
          idPagoProyectado: idPagoProyectado,
        ),
      ),
    )
        .then((created) {
      if (created == true && context.mounted) {
        context
            .read<PagosProyectadosBloc>()
            .add(const PagosProyectadosLoadRequested());
      }
    });
  }
}

class _PagoCard extends StatelessWidget {
  const _PagoCard({required this.item, required this.onTap});

  final PagoProyectadoItemEntity item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE6E6E6), width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0x05000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.drag_handle, color: Color(0xFFB9B9B9), size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.titulo,
                    style: const TextStyle(
                      fontFamily: HuntayTypography.fontFamily,
                      fontSize: HuntayTypography.sizeBase,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFE1251B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _MiniMetric(label: 'Total', value: _format(item.total)),
                      const SizedBox(width: 18),
                      _MiniMetric(label: 'Pagado', value: _format(item.pagado)),
                      const SizedBox(width: 18),
                      _MiniMetric(label: 'Pendiente', value: _format(item.pendiente)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Periodo',
                  style: TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: 10,
                    color: Color(0xFFB0B0B0),
                  ),
                ),
                Text(
                  item.periodo,
                  style: const TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeBase,
                    color: Color(0xFF757575),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Creado ${_formatShortDate(item.fechaCreacion)}',
                  style: const TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: 10,
                    color: Color(0xFFB0B0B0),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            const Icon(Icons.chevron_right, color: Color(0xFF9E9E9E), size: 28),
          ],
        ),
      ),
    );
  }

  String _format(dynamic value) => (value as num).toStringAsFixed(0);

  String _formatShortDate(DateTime date) {
    const months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    final yy = date.year.toString().substring(2);
    return '${date.day} ${months[date.month - 1]} $yy';
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: 10,
            color: Color(0xFF7A7A7A),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF333333),
          ),
        ),
      ],
    );
  }
}

class _DashboardBottomBar extends StatelessWidget {
  const _DashboardBottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE6E6E6), width: 0.8)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _BottomItem(icon: Icons.explore_outlined, label: 'Inicio', onTap: () {}),
          _BottomItem(icon: Icons.shopping_cart_outlined, label: 'Ventas', onTap: () {}),
          _BottomItem(icon: Icons.insert_chart_outlined, label: 'Reporte', onTap: () {}),
          _BottomItem(icon: Icons.card_giftcard_outlined, label: 'Beneficios', onTap: () {}),
          _BottomItem(icon: Icons.inventory_2_outlined, label: 'Inventario', onTap: () {}),
          _BottomItem(icon: Icons.hexagon_outlined, label: 'Config', onTap: () {}),
        ],
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  const _BottomItem({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF202020)),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: 10,
              color: Color(0xFF202020),
            ),
          ),
        ],
      ),
    );
  }
}

