import 'package:equatable/equatable.dart';

import '../../domain/entities/cuenta_bancaria_entity.dart';
import '../../domain/entities/operacion_caja_entity.dart';

enum AddMovimientoStatus { initial, loading, ready, submitting, success, failure }

class AddMovimientoState extends Equatable {
  const AddMovimientoState({
    required this.periodoId,
    required this.periodoEtiqueta,
    this.status = AddMovimientoStatus.initial,
    this.operaciones = const [],
    this.cuentas = const [],
    this.fechaSeleccionada,
    this.idOperacionSeleccionada,
    this.idCuentaSeleccionada,
    this.monto = '',
    this.detalle = '',
    this.comprobanteNombre,
    this.message,
  });

  final String periodoId;
  final String periodoEtiqueta;
  final AddMovimientoStatus status;
  final List<OperacionCajaEntity> operaciones;
  final List<CuentaBancariaEntity> cuentas;
  final DateTime? fechaSeleccionada;
  final String? idOperacionSeleccionada;
  final String? idCuentaSeleccionada;
  final String monto;
  final String detalle;
  final String? comprobanteNombre;
  final String? message;

  OperacionCajaEntity? get operacionSeleccionada {
    if (idOperacionSeleccionada == null) return null;
    for (final item in operaciones) {
      if (item.idOperacionCaja == idOperacionSeleccionada) return item;
    }
    return null;
  }

  CuentaBancariaEntity? get cuentaSeleccionada {
    if (idCuentaSeleccionada == null) return null;
    for (final item in cuentas) {
      if (item.idCuentaBancaria == idCuentaSeleccionada) return item;
    }
    return null;
  }

  bool get isSubmitEnabled {
    if (status == AddMovimientoStatus.submitting) return false;
    if (fechaSeleccionada == null) return false;
    if (idOperacionSeleccionada == null) return false;
    if (idCuentaSeleccionada == null) return false;
    return _parseMonto(monto) > 0;
  }

  AddMovimientoState copyWith({
    AddMovimientoStatus? status,
    List<OperacionCajaEntity>? operaciones,
    List<CuentaBancariaEntity>? cuentas,
    DateTime? fechaSeleccionada,
    bool clearFecha = false,
    String? idOperacionSeleccionada,
    String? idCuentaSeleccionada,
    String? monto,
    String? detalle,
    String? comprobanteNombre,
    bool clearComprobante = false,
    String? message,
    bool clearMessage = false,
  }) {
    return AddMovimientoState(
      periodoId: periodoId,
      periodoEtiqueta: periodoEtiqueta,
      status: status ?? this.status,
      operaciones: operaciones ?? this.operaciones,
      cuentas: cuentas ?? this.cuentas,
      fechaSeleccionada:
          clearFecha ? null : (fechaSeleccionada ?? this.fechaSeleccionada),
      idOperacionSeleccionada:
          idOperacionSeleccionada ?? this.idOperacionSeleccionada,
      idCuentaSeleccionada: idCuentaSeleccionada ?? this.idCuentaSeleccionada,
      monto: monto ?? this.monto,
      detalle: detalle ?? this.detalle,
      comprobanteNombre: clearComprobante
          ? null
          : (comprobanteNombre ?? this.comprobanteNombre),
      message: clearMessage ? null : (message ?? this.message),
    );
  }

  @override
  List<Object?> get props => [
        periodoId,
        periodoEtiqueta,
        status,
        operaciones,
        cuentas,
        fechaSeleccionada,
        idOperacionSeleccionada,
        idCuentaSeleccionada,
        monto,
        detalle,
        comprobanteNombre,
        message,
      ];

  static double _parseMonto(String input) {
    final normalized = input.replaceAll(',', '.').trim();
    return double.tryParse(normalized) ?? 0;
  }
}

