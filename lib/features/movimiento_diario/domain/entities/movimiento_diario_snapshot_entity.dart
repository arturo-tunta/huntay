import 'package:equatable/equatable.dart';

import 'movimiento_financiero_entity.dart';
import 'movimiento_periodo_entity.dart';
import 'movimiento_resumen_entity.dart';

class MovimientoDiarioSnapshotEntity extends Equatable {
  const MovimientoDiarioSnapshotEntity({
    required this.periodo,
    required this.resumen,
    required this.movimientos,
  });

  final MovimientoPeriodoEntity periodo;
  final MovimientoResumenEntity resumen;
  final List<MovimientoFinancieroEntity> movimientos;

  @override
  List<Object?> get props => [periodo, resumen, movimientos];
}

