import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/create_movimiento_financiero_input.dart';
import '../../domain/usecases/create_movimiento_financiero_usecase.dart';
import '../../domain/usecases/get_cuentas_bancarias_usecase.dart';
import '../../domain/usecases/get_operaciones_caja_usecase.dart';
import 'add_movimiento_event.dart';
import 'add_movimiento_state.dart';

class AddMovimientoBloc extends Bloc<AddMovimientoEvent, AddMovimientoState> {
  AddMovimientoBloc({
    required String periodoId,
    required String periodoEtiqueta,
    required GetOperacionesCajaUsecase getOperacionesCaja,
    required GetCuentasBancariasUsecase getCuentasBancarias,
    required CreateMovimientoFinancieroUsecase createMovimiento,
  })  : _getOperacionesCaja = getOperacionesCaja,
        _getCuentasBancarias = getCuentasBancarias,
        _createMovimiento = createMovimiento,
        super(
          AddMovimientoState(
            periodoId: periodoId,
            periodoEtiqueta: periodoEtiqueta,
          ),
        ) {
    on<AddMovimientoInitialized>(_onInitialized);
    on<AddMovimientoFechaChanged>(_onFechaChanged);
    on<AddMovimientoOperacionChanged>(_onOperacionChanged);
    on<AddMovimientoCuentaChanged>(_onCuentaChanged);
    on<AddMovimientoMontoChanged>(_onMontoChanged);
    on<AddMovimientoDetalleChanged>(_onDetalleChanged);
    on<AddMovimientoComprobanteMockAttached>(_onComprobanteAttached);
    on<AddMovimientoSubmitted>(_onSubmitted);
  }

  final GetOperacionesCajaUsecase _getOperacionesCaja;
  final GetCuentasBancariasUsecase _getCuentasBancarias;
  final CreateMovimientoFinancieroUsecase _createMovimiento;

  Future<void> _onInitialized(
    AddMovimientoInitialized event,
    Emitter<AddMovimientoState> emit,
  ) async {
    emit(state.copyWith(status: AddMovimientoStatus.loading, clearMessage: true));

    try {
      final operaciones = await _getOperacionesCaja();
      final cuentas = await _getCuentasBancarias();

      emit(
        state.copyWith(
          status: AddMovimientoStatus.ready,
          operaciones: operaciones,
          cuentas: cuentas,
          idOperacionSeleccionada:
              operaciones.isEmpty ? null : operaciones.first.idOperacionCaja,
          idCuentaSeleccionada:
              cuentas.isEmpty ? null : cuentas.first.idCuentaBancaria,
          fechaSeleccionada: DateTime.now(),
          clearMessage: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AddMovimientoStatus.failure,
          message: 'No se pudo cargar el formulario. ${e.toString()}',
        ),
      );
    }
  }

  void _onFechaChanged(
    AddMovimientoFechaChanged event,
    Emitter<AddMovimientoState> emit,
  ) {
    emit(
      state.copyWith(
        fechaSeleccionada: event.fecha,
        status: AddMovimientoStatus.ready,
        clearMessage: true,
      ),
    );
  }

  void _onOperacionChanged(
    AddMovimientoOperacionChanged event,
    Emitter<AddMovimientoState> emit,
  ) {
    emit(
      state.copyWith(
        idOperacionSeleccionada: event.idOperacion,
        status: AddMovimientoStatus.ready,
        clearMessage: true,
      ),
    );
  }

  void _onCuentaChanged(
    AddMovimientoCuentaChanged event,
    Emitter<AddMovimientoState> emit,
  ) {
    emit(
      state.copyWith(
        idCuentaSeleccionada: event.idCuenta,
        status: AddMovimientoStatus.ready,
        clearMessage: true,
      ),
    );
  }

  void _onMontoChanged(
    AddMovimientoMontoChanged event,
    Emitter<AddMovimientoState> emit,
  ) {
    emit(
      state.copyWith(
        monto: event.monto,
        status: AddMovimientoStatus.ready,
        clearMessage: true,
      ),
    );
  }

  void _onDetalleChanged(
    AddMovimientoDetalleChanged event,
    Emitter<AddMovimientoState> emit,
  ) {
    emit(
      state.copyWith(
        detalle: event.detalle,
        status: AddMovimientoStatus.ready,
        clearMessage: true,
      ),
    );
  }

  void _onComprobanteAttached(
    AddMovimientoComprobanteMockAttached event,
    Emitter<AddMovimientoState> emit,
  ) {
    emit(
      state.copyWith(
        comprobanteNombre: 'mock_comprobante_pago.jpg',
        status: AddMovimientoStatus.ready,
        clearMessage: true,
      ),
    );
  }

  Future<void> _onSubmitted(
    AddMovimientoSubmitted event,
    Emitter<AddMovimientoState> emit,
  ) async {
    final validationMessage = _validate(state);
    if (validationMessage != null) {
      emit(
        state.copyWith(
          status: AddMovimientoStatus.failure,
          message: validationMessage,
        ),
      );
      return;
    }

    emit(state.copyWith(status: AddMovimientoStatus.submitting, clearMessage: true));

    try {
      await _createMovimiento(
        input: CreateMovimientoFinancieroInput(
          idPeriodo: state.periodoId,
          idUsuarioRegistra: 'uuid-seg-001',
          idCuentaBancariaAfectada: state.idCuentaSeleccionada!,
          idOperacionCajaConcepto: state.idOperacionSeleccionada!,
          fechaHoraMovimiento: state.fechaSeleccionada!,
          montoTotalMonedaLocal: _parseMonto(state.monto),
          comentario: state.detalle.trim().isEmpty ? null : state.detalle.trim(),
          urlComprobanteAdjunto: state.comprobanteNombre,
        ),
      );

      emit(
        state.copyWith(
          status: AddMovimientoStatus.success,
          message: 'Movimiento registrado correctamente.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AddMovimientoStatus.failure,
          message: 'No se pudo guardar el movimiento. ${e.toString()}',
        ),
      );
    }
  }

  String? _validate(AddMovimientoState current) {
    if (current.fechaSeleccionada == null) return 'Selecciona la fecha de operacion.';
    if (current.idOperacionSeleccionada == null) return 'Selecciona la operacion.';
    if (current.idCuentaSeleccionada == null) return 'Selecciona la cuenta bancaria.';

    final monto = _parseMonto(current.monto);
    if (monto <= 0) return 'Ingresa un monto valido mayor a 0.';

    if (current.fechaSeleccionada!.isAfter(DateTime.now())) {
      return 'La fecha no puede ser futura.';
    }

    return null;
  }

  double _parseMonto(String input) {
    final normalized = input.replaceAll(',', '.').trim();
    return double.tryParse(normalized) ?? 0;
  }
}

