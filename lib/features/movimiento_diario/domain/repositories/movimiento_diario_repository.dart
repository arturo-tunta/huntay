import '../entities/cuenta_bancaria_entity.dart';
import '../entities/create_movimiento_financiero_input.dart';
import '../entities/movimiento_diario_snapshot_entity.dart';
import '../entities/movimiento_detalle_entity.dart';
import '../entities/movimiento_periodo_entity.dart';
import '../entities/operacion_caja_entity.dart';

abstract class MovimientoDiarioRepository {
  Future<List<MovimientoPeriodoEntity>> getPeriodos();

  Future<MovimientoDiarioSnapshotEntity> getSnapshotByPeriodo({
    required String idPeriodo,
  });

  Future<void> deleteMovimiento({required String idMovimientoFinanciero});

  Future<List<OperacionCajaEntity>> getOperacionesCaja();

  Future<List<CuentaBancariaEntity>> getCuentasBancarias();

  Future<void> createMovimiento({
    required CreateMovimientoFinancieroInput input,
  });

  Future<MovimientoDetalleEntity> getMovimientoDetalle({
    required String idMovimientoFinanciero,
  });
}
