import 'package:equatable/equatable.dart';

abstract class BuscarOperacionPptoEvent extends Equatable {
  const BuscarOperacionPptoEvent();

  @override
  List<Object?> get props => [];
}

class BuscarOperacionPptoLoadRequested extends BuscarOperacionPptoEvent {
  const BuscarOperacionPptoLoadRequested();
}

class BuscarOperacionPptoQueryChanged extends BuscarOperacionPptoEvent {
  const BuscarOperacionPptoQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

