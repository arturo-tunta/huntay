import 'package:equatable/equatable.dart';

abstract class MovimientoDiarioEvent extends Equatable {
  const MovimientoDiarioEvent();

  @override
  List<Object?> get props => [];
}

class MovimientoDiarioLoadRequested extends MovimientoDiarioEvent {
  const MovimientoDiarioLoadRequested();
}

class MovimientoDiarioPeriodoChanged extends MovimientoDiarioEvent {
  const MovimientoDiarioPeriodoChanged(this.idPeriodo);

  final String idPeriodo;

  @override
  List<Object?> get props => [idPeriodo];
}

class MovimientoDiarioDeleteRequested extends MovimientoDiarioEvent {
  const MovimientoDiarioDeleteRequested(this.idMovimientoFinanciero);

  final String idMovimientoFinanciero;

  @override
  List<Object?> get props => [idMovimientoFinanciero];
}

