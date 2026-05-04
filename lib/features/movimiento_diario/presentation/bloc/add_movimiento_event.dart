import 'package:equatable/equatable.dart';

abstract class AddMovimientoEvent extends Equatable {
  const AddMovimientoEvent();

  @override
  List<Object?> get props => [];
}

class AddMovimientoInitialized extends AddMovimientoEvent {
  const AddMovimientoInitialized();
}

class AddMovimientoFechaChanged extends AddMovimientoEvent {
  const AddMovimientoFechaChanged(this.fecha);

  final DateTime fecha;

  @override
  List<Object?> get props => [fecha];
}

class AddMovimientoOperacionChanged extends AddMovimientoEvent {
  const AddMovimientoOperacionChanged(this.idOperacion);

  final String idOperacion;

  @override
  List<Object?> get props => [idOperacion];
}

class AddMovimientoCuentaChanged extends AddMovimientoEvent {
  const AddMovimientoCuentaChanged(this.idCuenta);

  final String idCuenta;

  @override
  List<Object?> get props => [idCuenta];
}

class AddMovimientoMontoChanged extends AddMovimientoEvent {
  const AddMovimientoMontoChanged(this.monto);

  final String monto;

  @override
  List<Object?> get props => [monto];
}

class AddMovimientoDetalleChanged extends AddMovimientoEvent {
  const AddMovimientoDetalleChanged(this.detalle);

  final String detalle;

  @override
  List<Object?> get props => [detalle];
}

class AddMovimientoComprobanteMockAttached extends AddMovimientoEvent {
  const AddMovimientoComprobanteMockAttached();
}

class AddMovimientoSubmitted extends AddMovimientoEvent {
  const AddMovimientoSubmitted();
}

