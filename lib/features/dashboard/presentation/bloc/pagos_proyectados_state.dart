import 'package:equatable/equatable.dart';

import '../../domain/entities/pago_proyectado_item_entity.dart';

abstract class PagosProyectadosState extends Equatable {
  const PagosProyectadosState();

  @override
  List<Object?> get props => [];
}

class PagosProyectadosInitial extends PagosProyectadosState {
  const PagosProyectadosInitial();
}

class PagosProyectadosLoading extends PagosProyectadosState {
  const PagosProyectadosLoading();
}

class PagosProyectadosLoaded extends PagosProyectadosState {
  const PagosProyectadosLoaded({required this.items});

  final List<PagoProyectadoItemEntity> items;

  @override
  List<Object?> get props => [items];
}

class PagosProyectadosError extends PagosProyectadosState {
  const PagosProyectadosError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

