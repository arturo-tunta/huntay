import '../entities/pago_proyectado_detalle_entity.dart';
import '../entities/pago_proyectado_item_entity.dart';
import '../entities/pago_proyectado_operacion_entity.dart';

abstract class DashboardRepository {
  Future<List<PagoProyectadoItemEntity>> getPagosProyectados();

  Future<PagoProyectadoDetalleEntity> getPagoProyectadoDetalle({
    String? idPagoProyectado,
  });

  Future<List<PagoProyectadoOperacionEntity>> getOperaciones({
    String? query,
  });

  Future<PagoProyectadoDetalleEntity> savePagoProyectado({
    required PagoProyectadoDetalleEntity detalle,
  });
}

