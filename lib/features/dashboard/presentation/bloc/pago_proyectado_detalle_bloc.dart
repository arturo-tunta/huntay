import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/entities/pago_proyectado_linea_entity.dart';
import 'pago_proyectado_detalle_event.dart';
import 'pago_proyectado_detalle_state.dart';

class PagoProyectadoDetalleBloc
    extends Bloc<PagoProyectadoDetalleEvent, PagoProyectadoDetalleState> {
  PagoProyectadoDetalleBloc({required DashboardRepositoryImpl repository})
      : _repository = repository,
        super(const PagoProyectadoDetalleState()) {
    on<PagoProyectadoDetalleLoadRequested>(_onLoadRequested);
    on<PagoProyectadoDetalleOperacionSelected>(_onOperacionSelected);
    on<PagoProyectadoDetalleMontoChanged>(_onMontoChanged);
    on<PagoProyectadoDetalleLineaAddRequested>(_onLineaAddRequested);
    on<PagoProyectadoDetalleLineaRemoveRequested>(_onLineaRemoveRequested);
    on<PagoProyectadoDetalleSaveRequested>(_onSaveRequested);
  }

  final DashboardRepositoryImpl _repository;
  int _lineCounter = 1;

  Future<void> _onLoadRequested(
    PagoProyectadoDetalleLoadRequested event,
    Emitter<PagoProyectadoDetalleState> emit,
  ) async {
    emit(state.copyWith(status: PagoProyectadoDetalleStatus.loading, clearMessage: true));

    try {
      final detalle = await _repository.getPagoProyectadoDetalle(
        idPagoProyectado: event.idPagoProyectado,
      );
      emit(state.copyWith(
        status: PagoProyectadoDetalleStatus.loaded,
        detalle: detalle,
        operacionSeleccionada: null,
        montoTemporal: '',
        clearMessage: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: PagoProyectadoDetalleStatus.error,
        message: e.toString(),
      ));
    }
  }

  void _onOperacionSelected(
    PagoProyectadoDetalleOperacionSelected event,
    Emitter<PagoProyectadoDetalleState> emit,
  ) {
    emit(state.copyWith(operacionSeleccionada: event.operacion, clearMessage: true));
  }

  void _onMontoChanged(
    PagoProyectadoDetalleMontoChanged event,
    Emitter<PagoProyectadoDetalleState> emit,
  ) {
    emit(state.copyWith(montoTemporal: event.monto, clearMessage: true));
  }

  void _onLineaAddRequested(
    PagoProyectadoDetalleLineaAddRequested event,
    Emitter<PagoProyectadoDetalleState> emit,
  ) {
    final detalle = state.detalle;
    final operacion = state.operacionSeleccionada;
    final monto = double.tryParse(state.montoTemporal.replaceAll(',', '.'));

    if (detalle == null) {
      emit(state.copyWith(status: PagoProyectadoDetalleStatus.error, message: 'No hay detalle cargado.'));
      return;
    }

    if (operacion == null) {
      emit(state.copyWith(message: 'Selecciona una operación antes de agregarla.', clearMessage: false));
      return;
    }

    if (monto == null || monto <= 0) {
      emit(state.copyWith(message: 'Ingresa un monto válido.', clearMessage: false));
      return;
    }

    final newLine = PagoProyectadoLineaEntity(
      idLinea: _buildLineId(),
      idOperacion: operacion.idOperacion,
      nombreOperacion: operacion.nombreOperacion,
      monto: monto,
    );

    final updated = detalle.copyWith(lineas: [...detalle.lineas, newLine]);
    emit(state.copyWith(
      detalle: updated,
      operacionSeleccionada: null,
      montoTemporal: '',
      clearMessage: true,
    ));
  }

  void _onLineaRemoveRequested(
    PagoProyectadoDetalleLineaRemoveRequested event,
    Emitter<PagoProyectadoDetalleState> emit,
  ) {
    final detalle = state.detalle;
    if (detalle == null) return;

    final updated = detalle.copyWith(
      lineas: detalle.lineas.where((linea) => linea.idLinea != event.idLinea).toList(),
    );
    emit(state.copyWith(detalle: updated, clearMessage: true));
  }

  Future<void> _onSaveRequested(
    PagoProyectadoDetalleSaveRequested event,
    Emitter<PagoProyectadoDetalleState> emit,
  ) async {
    final detalle = state.detalle;
    if (detalle == null) return;

    emit(state.copyWith(status: PagoProyectadoDetalleStatus.saving, clearMessage: true));

    try {
      final saved = await _repository.savePagoProyectado(detalle: detalle);
      emit(state.copyWith(
        status: PagoProyectadoDetalleStatus.success,
        detalle: saved,
        message: 'Pago proyectado guardado correctamente.',
      ));
      emit(state.copyWith(status: PagoProyectadoDetalleStatus.loaded, clearMessage: true));
    } catch (e) {
      emit(state.copyWith(status: PagoProyectadoDetalleStatus.error, message: e.toString()));
    }
  }

  String _buildLineId() {
    final value = 'linea-local-${_lineCounter.toString().padLeft(3, '0')}';
    _lineCounter++;
    return value;
  }
}

