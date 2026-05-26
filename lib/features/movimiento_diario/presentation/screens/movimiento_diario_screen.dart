import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../user_management/data/repositories/user_management_repository_impl.dart';
import '../../../inventory_multi_almacen/presentation/screens/product_list_screen.dart';
import '../../../inventory_multi_almacen/presentation/screens/category_list_screen.dart';
import 'package:huntay/features/movimiento_diario/data/repositories/movimiento_diario_repository_impl.dart';
import 'package:huntay/features/movimiento_diario/domain/usecases/get_movimiento_detalle_usecase.dart';
import 'package:huntay/features/movimiento_diario/presentation/screens/add_movimiento_screen.dart';
import 'package:huntay/features/movimiento_diario/presentation/screens/detalle_movimiento_screen.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_bottom_sheet.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../dashboard/presentation/screens/pagos_proyectados_screen.dart';
import '../bloc/detalle_movimiento_bloc.dart';
import '../bloc/detalle_movimiento_event.dart';
import '../bloc/movimiento_diario_bloc.dart';
import '../bloc/movimiento_diario_event.dart';
import '../bloc/movimiento_diario_state.dart';
import '../widgets/swipeable_movimiento_row.dart';

class MovimientoDiarioScreen extends StatelessWidget {
  const MovimientoDiarioScreen({super.key, required this.user});

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MovimientoDiarioBloc, MovimientoDiarioState>(
      listener: (context, state) {
        if (state is MovimientoDiarioError) {
          HuntaySnackbar.error(
            title: 'Error',
            description: state.message,
          ).show(context);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: SafeArea(
            child: _buildBody(context, state),
          ),
          bottomNavigationBar: _DashboardBottomBar(user: user),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, MovimientoDiarioState state) {
    if (state is MovimientoDiarioInitial || state is MovimientoDiarioLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE1251B),
          strokeWidth: 2.5,
        ),
      );
    }

    if (state is MovimientoDiarioError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'No se pudo cargar movimiento diario',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeBase,
                  color: Color(0xFF616161),
                ),
              ),
              const SizedBox(height: 14),
              TextButton.icon(
                onPressed: () => context
                    .read<MovimientoDiarioBloc>()
                    .add(const MovimientoDiarioLoadRequested()),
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
        ),
      );
    }

    final loaded = state as MovimientoDiarioLoaded;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Text(
            'Movimiento diario',
            style: TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeTitle,
              fontWeight: FontWeight.w600,
              color: Color(0xFF212121),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: InkWell(
            onTap: () => _pickPeriodo(context, loaded),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Periodo ${loaded.periodoSeleccionado.etiquetaUi}',
                  style: const TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeBase,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF444444),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 18,
                  color: Color(0xFFE1251B),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        _SummaryRow(
          saldo: _formatAmount(loaded.resumen.saldo),
          saldoInicial: _formatAmount(loaded.resumen.saldoInicial),
          ingreso: _formatAmount(loaded.resumen.ingreso),
          salida: _formatAmount(loaded.resumen.salida),
        ),
        const SizedBox(height: 14),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Row(
            children: [
              SizedBox(
                width: 90,
                child: Text(
                  'Fecha',
                  style: TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeBase,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
              SizedBox(width: 26),
              Expanded(
                child: Text(
                  'Concepto',
                  style: TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeBase,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
              SizedBox(
                width: 74,
                child: Text(
                  'Monto',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeBase,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(22, 12, 22, 10),
          child: Divider(
            color: Color(0xFFE8B8B6),
            height: 1,
            thickness: 0.8,
          ),
        ),
        Expanded(
          child: loaded.movimientos.isEmpty
              ? const Center(
                  child: Text(
                    'No hay movimientos en el periodo',
                    style: TextStyle(
                      fontFamily: HuntayTypography.fontFamily,
                      fontSize: HuntayTypography.sizeBase,
                      color: Color(0xFF757575),
                    ),
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: loaded.movimientos.length,
                  itemBuilder: (context, index) {
                    final mov = loaded.movimientos[index];
                    return SwipeableMovimientoRow(
                      movimiento: mov,
                      dateLabel: _formatDate(mov.fechaHoraMovimiento),
                      onTap: () {
                        final repo = MovimientoDiarioRepositoryImpl();
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BlocProvider(
                              create: (_) => DetalleMovimientoBloc(
                                getMovimientoDetalle: GetMovimientoDetalleUsecase(repo),
                              )..add(
                                  DetalleMovimientoLoadRequested(
                                    mov.idMovimientoFinanciero,
                                  ),
                                ),
                              child: const DetalleMovimientoScreen(),
                            ),
                          ),
                        );
                      },
                      onDelete: loaded.processingDelete
                          ? () {}
                          : () => context.read<MovimientoDiarioBloc>().add(
                                MovimientoDiarioDeleteRequested(
                                  mov.idMovimientoFinanciero,
                                ),
                              ),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 18),
          child: Center(
            child: TextButton.icon(
              onPressed: () async {
                final created = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddMovimientoScreen(
                      periodoId: loaded.periodoSeleccionadoId,
                      periodoEtiqueta: loaded.periodoSeleccionado.etiquetaUi,
                    ),
                  ),
                );

                if (created == true && context.mounted) {
                  context.read<MovimientoDiarioBloc>().add(
                        MovimientoDiarioPeriodoChanged(
                          loaded.periodoSeleccionadoId,
                        ),
                      );
                }
              },
              icon: const Icon(Icons.add, color: Color(0xFF333333), size: 22),
              label: const Text(
                'Agregar movimiento',
                style: TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeTitle,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF333333),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickPeriodo(
    BuildContext context,
    MovimientoDiarioLoaded state,
  ) async {
    final selected = await HuntayBottomSheet.showSimpleList(
      context,
      title: 'Seleccionar periodo',
      items: state.periodos.map((e) => e.etiquetaUi).toList(),
    );

    if (selected == null || !context.mounted) return;

    final periodo = state.periodos.firstWhere(
      (item) => item.etiquetaUi == selected,
      orElse: () => state.periodos.first,
    );

    context
        .read<MovimientoDiarioBloc>()
        .add(MovimientoDiarioPeriodoChanged(periodo.idPeriodo));
  }

  String _formatDate(DateTime date) {
    const days = ['Lun', 'Mar', 'Mie', 'Jue', 'Vie', 'Sab', 'Dom'];
    const months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    final yy = date.year.toString().substring(2);
    return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]} $yy';
  }

  String _formatAmount(double value) {
    return value.toStringAsFixed(2);
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.saldo,
    required this.saldoInicial,
    required this.ingreso,
    required this.salida,
  });

  final String saldo;
  final String saldoInicial;
  final String ingreso;
  final String salida;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          _SummaryItem(label: 'Saldo', value: saldo),
          _SummaryItem(label: 'Saldo inicial', value: saldoInicial),
          _SummaryItem(label: 'Ingreso', value: ingreso),
          _SummaryItem(label: 'Salida', value: salida),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeBase,
              fontWeight: FontWeight.w400,
              color: Color(0xFF757575),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeTitle,
              fontWeight: FontWeight.w400,
              color: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardBottomBar extends StatelessWidget {
  const _DashboardBottomBar({required this.user});

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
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
          _BottomItem(
            icon: Icons.trending_up_outlined,
            label: 'Pagos',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const PagosProyectadosScreen(),
              ),
            ),
          ),
          // Productos icon (visible to users with inventario_productos)
          _BottomItem(
            icon: Icons.inventory_2_outlined,
            label: 'Productos',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const InventoryProductListScreen(),
                ),
              );
            },
          ),
          // Categorías icon (visible solo si el usuario tiene permiso 'categorias')
          FutureBuilder<Set<String>>(
            future: UserManagementRepositoryImpl().getAssignedPermissions(idUsuario: user.idUsuario),
            builder: (context, snapshot) {
              final allowed = snapshot.hasData && snapshot.data!.contains('dashboard') && snapshot.data!.contains('categorias');
              if (!allowed) return const SizedBox.shrink();

              return _BottomItem(
                icon: Icons.label_outline,
                label: 'Categorías',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CategoryListScreen(),
                    ),
                  );
                },
              );
            },
          ),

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
              fontWeight: FontWeight.w400,
              color: Color(0xFF202020),
            ),
          ),
        ],
      ),
    );
  }
}

