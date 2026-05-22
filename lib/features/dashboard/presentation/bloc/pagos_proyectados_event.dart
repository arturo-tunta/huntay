import 'package:equatable/equatable.dart';

abstract class PagosProyectadosEvent extends Equatable {
  const PagosProyectadosEvent();

  @override
  List<Object?> get props => [];
}

class PagosProyectadosLoadRequested extends PagosProyectadosEvent {
  const PagosProyectadosLoadRequested();
}

