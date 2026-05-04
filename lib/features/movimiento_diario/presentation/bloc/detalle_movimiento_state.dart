import 'package:equatable/equatable.dart';

import '../../domain/entities/movimiento_detalle_entity.dart';

abstract class DetalleMovimientoState extends Equatable {
  const DetalleMovimientoState();

  @override
  List<Object?> get props => [];
}

class DetalleMovimientoInitial extends DetalleMovimientoState {
  const DetalleMovimientoInitial();
}

class DetalleMovimientoLoading extends DetalleMovimientoState {
  const DetalleMovimientoLoading();
}

class DetalleMovimientoLoaded extends DetalleMovimientoState {
  const DetalleMovimientoLoaded(this.detalle);

  final MovimientoDetalleEntity detalle;

  @override
  List<Object?> get props => [detalle];
}

class DetalleMovimientoError extends DetalleMovimientoState {
  const DetalleMovimientoError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

