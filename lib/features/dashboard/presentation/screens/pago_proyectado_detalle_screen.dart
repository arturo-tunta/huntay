import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../bloc/pago_proyectado_detalle_bloc.dart';
import '../bloc/pago_proyectado_detalle_event.dart';
import '../bloc/pago_proyectado_detalle_state.dart';
import 'buscar_operacion_ppto_screen.dart';

class PagoProyectadoDetalleScreen extends StatelessWidget {
  const PagoProyectadoDetalleScreen({
    super.key,
    required this.repository,
    this.idPagoProyectado,
  });

  final DashboardRepositoryImpl repository;
  final String? idPagoProyectado;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PagoProyectadoDetalleBloc(repository: repository)
        ..add(PagoProyectadoDetalleLoadRequested(idPagoProyectado: idPagoProyectado)),
      child: const _PagoProyectadoDetalleView(),
    );
  }
}

class _PagoProyectadoDetalleView extends StatefulWidget {
  const _PagoProyectadoDetalleView();

  @override
  State<_PagoProyectadoDetalleView> createState() => _PagoProyectadoDetalleViewState();
}

class _PagoProyectadoDetalleViewState extends State<_PagoProyectadoDetalleView> {
  late final TextEditingController _operacionController;
  late final TextEditingController _montoController;

  @override
  void initState() {
    super.initState();
    _operacionController = TextEditingController();
    _montoController = TextEditingController();
  }

  @override
  void dispose() {
    _operacionController.dispose();
    _montoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PagoProyectadoDetalleBloc, PagoProyectadoDetalleState>(
      listener: (context, state) {
        if (state.status == PagoProyectadoDetalleStatus.error && state.message != null) {
          HuntaySnackbar.error(title: 'Error', description: state.message!).show(context);
        }
        if (state.status == PagoProyectadoDetalleStatus.success) {
          HuntaySnackbar.success(
            title: 'Listo',
            description: state.message ?? 'Pago proyectado guardado correctamente.',
          ).show(context);
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        _syncControllers(state);

        return Scaffold(
          backgroundColor: const Color(0xFFF7F7F7),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
              child: _buildBody(context, state),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PagoProyectadoDetalleState state) {
    if (state.status == PagoProyectadoDetalleStatus.initial ||
        state.status == PagoProyectadoDetalleStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE1251B),
          strokeWidth: 2.5,
        ),
      );
    }

    if (state.status == PagoProyectadoDetalleStatus.error || state.detalle == null) {
      return Center(
        child: Text(
          state.message ?? 'No se pudo cargar el detalle',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF616161),
          ),
        ),
      );
    }

    final detalle = state.detalle!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).pop(false),
              icon: const Icon(Icons.arrow_back, color: Color(0xFFE1251B), size: 18),
              splashRadius: 18,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minHeight: 24, minWidth: 24),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                detalle.titulo,
                style: const TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeTitle,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF212121),
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.copy_all_outlined, color: Color(0xFFE1251B), size: 22),
              splashRadius: 18,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minHeight: 24, minWidth: 24),
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(false),
              icon: const Icon(Icons.close, color: Color(0xFF222222), size: 22),
              splashRadius: 18,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minHeight: 24, minWidth: 24),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              'Periodo: ${detalle.periodo}',
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                color: Color(0xFF616161),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              'Creado:  ${_formatShortDate(detalle.fechaCreacion)}',
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                color: Color(0xFF616161),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: HuntayTextField.search(
                hintText: 'Seleccionar operación',
                controller: _operacionController,
                readOnly: true,
                onTap: () => _pickOperacion(context),
                onSuffixTap: () => _pickOperacion(context),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 106,
              child: HuntayTextField.amount(
                hintText: 'Monto',
                controller: _montoController,
                onChanged: (value) => context
                    .read<PagoProyectadoDetalleBloc>()
                    .add(PagoProyectadoDetalleMontoChanged(value)),
              ),
            ),
            const SizedBox(width: 12),
            IconButton(
              onPressed: state.operacionSeleccionada == null
                  ? null
                  : () => context
                      .read<PagoProyectadoDetalleBloc>()
                      .add(const PagoProyectadoDetalleLineaAddRequested()),
              icon: const Icon(Icons.add, color: Color(0xFFE1251B), size: 30),
              splashRadius: 22,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minHeight: 34, minWidth: 34),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE6E6E6), width: 1),
            ),
            child: Column(
              children: [
                Expanded(
                  child: detalle.lineas.isEmpty
                      ? const Center(
                          child: Text(
                            'Aún no hay líneas agregadas',
                            style: TextStyle(
                              fontFamily: HuntayTypography.fontFamily,
                              fontSize: HuntayTypography.sizeBase,
                              color: Color(0xFF757575),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: detalle.lineas.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final linea = detalle.lineas[index];
                            return Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    linea.nombreOperacion,
                                    style: const TextStyle(
                                      fontFamily: HuntayTypography.fontFamily,
                                      fontSize: HuntayTypography.sizeBase,
                                      color: Color(0xFF444444),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                SizedBox(
                                  width: 82,
                                  child: Text(
                                    linea.monto.toStringAsFixed(0),
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontFamily: HuntayTypography.fontFamily,
                                      fontSize: HuntayTypography.sizeBase,
                                      color: Color(0xFF444444),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: () => context
                                      .read<PagoProyectadoDetalleBloc>()
                                      .add(PagoProyectadoDetalleLineaRemoveRequested(linea.idLinea)),
                                  icon: const Icon(Icons.delete_outline, color: Color(0xFFE1251B), size: 20),
                                  splashRadius: 18,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(minHeight: 24, minWidth: 24),
                                ),
                              ],
                            );
                          },
                        ),
                ),
                const Divider(color: Color(0xFFE8E8E8), height: 24, thickness: 0.8),
                Text(
                  'Total proyectado:   ${detalle.totalProyectado.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeTitle,
                    color: Color(0xFFE1251B),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: SizedBox(
            width: 170,
            child: HuntayButton.primary(
              text: state.status == PagoProyectadoDetalleStatus.saving ? 'Guardando...' : 'Guardar',
              onPressed: state.status == PagoProyectadoDetalleStatus.saving
                  ? () {}
                  : () => context
                      .read<PagoProyectadoDetalleBloc>()
                      .add(const PagoProyectadoDetalleSaveRequested()),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickOperacion(BuildContext context) async {
    final selected = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BuscarOperacionPptoScreen(repository: DashboardRepositoryImpl()),
      ),
    );

    if (!context.mounted || selected == null) return;

    context.read<PagoProyectadoDetalleBloc>().add(
          PagoProyectadoDetalleOperacionSelected(operacion: selected),
        );
  }

  void _syncControllers(PagoProyectadoDetalleState state) {
    final operacion = state.operacionSeleccionada?.nombreOperacion ?? '';
    if (_operacionController.text != operacion) {
      _operacionController.text = operacion;
    }

    final monto = state.montoTemporal;
    if (_montoController.text != monto) {
      _montoController.text = monto;
    }
  }

  String _formatShortDate(DateTime date) {
    const days = ['Lun', 'Mar', 'Mie', 'Jue', 'Vie', 'Sab', 'Dom'];
    const months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    final yy = date.year.toString().substring(2);
    return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]} $yy';
  }
}

