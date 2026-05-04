import 'package:equatable/equatable.dart';

abstract class DetalleMovimientoEvent extends Equatable {
  const DetalleMovimientoEvent();

  @override
  List<Object?> get props => [];
}

class DetalleMovimientoLoadRequested extends DetalleMovimientoEvent {
  const DetalleMovimientoLoadRequested(this.idMovimientoFinanciero);

  final String idMovimientoFinanciero;

  @override
  List<Object?> get props => [idMovimientoFinanciero];
}

