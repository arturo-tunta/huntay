import 'package:equatable/equatable.dart';

import '../../domain/entities/pago_proyectado_operacion_entity.dart';

abstract class BuscarOperacionPptoState extends Equatable {
  const BuscarOperacionPptoState();

  @override
  List<Object?> get props => [];
}

class BuscarOperacionPptoInitial extends BuscarOperacionPptoState {
  const BuscarOperacionPptoInitial();
}

class BuscarOperacionPptoLoading extends BuscarOperacionPptoState {
  const BuscarOperacionPptoLoading();
}

class BuscarOperacionPptoLoaded extends BuscarOperacionPptoState {
  const BuscarOperacionPptoLoaded({
    required this.operaciones,
    required this.filtered,
    this.query = '',
  });

  final List<PagoProyectadoOperacionEntity> operaciones;
  final List<PagoProyectadoOperacionEntity> filtered;
  final String query;

  @override
  List<Object?> get props => [operaciones, filtered, query];
}

class BuscarOperacionPptoError extends BuscarOperacionPptoState {
  const BuscarOperacionPptoError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

