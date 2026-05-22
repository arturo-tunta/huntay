import 'package:equatable/equatable.dart';

import '../../domain/entities/pago_proyectado_operacion_entity.dart';

abstract class PagoProyectadoDetalleEvent extends Equatable {
  const PagoProyectadoDetalleEvent();

  @override
  List<Object?> get props => [];
}

class PagoProyectadoDetalleLoadRequested extends PagoProyectadoDetalleEvent {
  const PagoProyectadoDetalleLoadRequested({this.idPagoProyectado});

  final String? idPagoProyectado;

  @override
  List<Object?> get props => [idPagoProyectado];
}

class PagoProyectadoDetalleOperacionSelected
    extends PagoProyectadoDetalleEvent {
  const PagoProyectadoDetalleOperacionSelected({required this.operacion});

  final PagoProyectadoOperacionEntity operacion;

  @override
  List<Object?> get props => [operacion];
}

class PagoProyectadoDetalleMontoChanged extends PagoProyectadoDetalleEvent {
  const PagoProyectadoDetalleMontoChanged(this.monto);

  final String monto;

  @override
  List<Object?> get props => [monto];
}

class PagoProyectadoDetalleLineaAddRequested extends PagoProyectadoDetalleEvent {
  const PagoProyectadoDetalleLineaAddRequested();
}

class PagoProyectadoDetalleLineaRemoveRequested
    extends PagoProyectadoDetalleEvent {
  const PagoProyectadoDetalleLineaRemoveRequested(this.idLinea);

  final String idLinea;

  @override
  List<Object?> get props => [idLinea];
}

class PagoProyectadoDetalleSaveRequested extends PagoProyectadoDetalleEvent {
  const PagoProyectadoDetalleSaveRequested();
}

