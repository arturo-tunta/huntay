import 'package:equatable/equatable.dart';

import '../../domain/entities/movimiento_financiero_entity.dart';
import '../../domain/entities/movimiento_periodo_entity.dart';
import '../../domain/entities/movimiento_resumen_entity.dart';

abstract class MovimientoDiarioState extends Equatable {
  const MovimientoDiarioState();

  @override
  List<Object?> get props => [];
}

class MovimientoDiarioInitial extends MovimientoDiarioState {
  const MovimientoDiarioInitial();
}

class MovimientoDiarioLoading extends MovimientoDiarioState {
  const MovimientoDiarioLoading();
}

class MovimientoDiarioLoaded extends MovimientoDiarioState {
  const MovimientoDiarioLoaded({
    required this.periodos,
    required this.periodoSeleccionadoId,
    required this.resumen,
    required this.movimientos,
    this.processingDelete = false,
  });

  final List<MovimientoPeriodoEntity> periodos;
  final String periodoSeleccionadoId;
  final MovimientoResumenEntity resumen;
  final List<MovimientoFinancieroEntity> movimientos;
  final bool processingDelete;

  MovimientoPeriodoEntity get periodoSeleccionado => periodos.firstWhere(
        (item) => item.idPeriodo == periodoSeleccionadoId,
        orElse: () => periodos.first,
      );

  MovimientoDiarioLoaded copyWith({
    List<MovimientoPeriodoEntity>? periodos,
    String? periodoSeleccionadoId,
    MovimientoResumenEntity? resumen,
    List<MovimientoFinancieroEntity>? movimientos,
    bool? processingDelete,
  }) {
    return MovimientoDiarioLoaded(
      periodos: periodos ?? this.periodos,
      periodoSeleccionadoId: periodoSeleccionadoId ?? this.periodoSeleccionadoId,
      resumen: resumen ?? this.resumen,
      movimientos: movimientos ?? this.movimientos,
      processingDelete: processingDelete ?? this.processingDelete,
    );
  }

  @override
  List<Object?> get props => [
        periodos,
        periodoSeleccionadoId,
        resumen,
        movimientos,
        processingDelete,
      ];
}

class MovimientoDiarioError extends MovimientoDiarioState {
  const MovimientoDiarioError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
