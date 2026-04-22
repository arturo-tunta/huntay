import '../entities/movimiento_diario_snapshot_entity.dart';
import '../entities/movimiento_periodo_entity.dart';

abstract class MovimientoDiarioRepository {
  Future<List<MovimientoPeriodoEntity>> getPeriodos();

  Future<MovimientoDiarioSnapshotEntity> getSnapshotByPeriodo({
    required String idPeriodo,
  });

  Future<void> deleteMovimiento({required String idMovimientoFinanciero});
}
