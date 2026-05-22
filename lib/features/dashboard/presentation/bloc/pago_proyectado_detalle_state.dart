import 'package:equatable/equatable.dart';

import '../../domain/entities/pago_proyectado_detalle_entity.dart';
import '../../domain/entities/pago_proyectado_operacion_entity.dart';

enum PagoProyectadoDetalleStatus { initial, loading, loaded, saving, success, error }

class PagoProyectadoDetalleState extends Equatable {
  const PagoProyectadoDetalleState({
    this.status = PagoProyectadoDetalleStatus.initial,
    this.detalle,
    this.operacionSeleccionada,
    this.montoTemporal = '',
    this.message,
  });

  final PagoProyectadoDetalleStatus status;
  final PagoProyectadoDetalleEntity? detalle;
  final PagoProyectadoOperacionEntity? operacionSeleccionada;
  final String montoTemporal;
  final String? message;

  bool get isReady => status == PagoProyectadoDetalleStatus.loaded || status == PagoProyectadoDetalleStatus.success;

  PagoProyectadoDetalleState copyWith({
    PagoProyectadoDetalleStatus? status,
    PagoProyectadoDetalleEntity? detalle,
    PagoProyectadoOperacionEntity? operacionSeleccionada,
    String? montoTemporal,
    String? message,
    bool clearMessage = false,
  }) {
    return PagoProyectadoDetalleState(
      status: status ?? this.status,
      detalle: detalle ?? this.detalle,
      operacionSeleccionada: operacionSeleccionada ?? this.operacionSeleccionada,
      montoTemporal: montoTemporal ?? this.montoTemporal,
      message: clearMessage ? null : (message ?? this.message),
    );
  }

  @override
  List<Object?> get props => [status, detalle, operacionSeleccionada, montoTemporal, message];
}

