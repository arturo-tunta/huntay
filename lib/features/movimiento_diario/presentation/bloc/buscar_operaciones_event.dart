import 'package:equatable/equatable.dart';

abstract class BuscarOperacionesEvent extends Equatable {
  const BuscarOperacionesEvent();

  @override
  List<Object?> get props => [];
}

class BuscarOperacionesQueryChanged extends BuscarOperacionesEvent {
  const BuscarOperacionesQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

