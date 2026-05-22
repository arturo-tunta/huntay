import '../../domain/entities/pago_proyectado_detalle_entity.dart';
import '../../domain/entities/pago_proyectado_item_entity.dart';
import '../../domain/entities/pago_proyectado_linea_entity.dart';
import '../../domain/entities/pago_proyectado_operacion_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  static final List<PagoProyectadoOperacionEntity> _operaciones = [
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-001',
      nombreOperacion: 'Marketing FB',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-002',
      nombreOperacion: 'Alquiler Mall',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-003',
      nombreOperacion: 'Alquiler facturación',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-004',
      nombreOperacion: 'Préstamo (hasta JUN)',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-005',
      nombreOperacion: 'Renovación mall',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-006',
      nombreOperacion: 'Gratificación Canales',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-007',
      nombreOperacion: 'Gratificación Sarait',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-008',
      nombreOperacion: 'Planilla Canales',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-009',
      nombreOperacion: 'Planilla Angélica',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-010',
      nombreOperacion: 'IGV',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-011',
      nombreOperacion: 'RENTA',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-012',
      nombreOperacion: 'Pago Entel',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-013',
      nombreOperacion: 'Pago Claro Duplica',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-014',
      nombreOperacion: 'Agencia Marketing',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-015',
      nombreOperacion: 'Compra externa',
    ),
    const PagoProyectadoOperacionEntity(
      idOperacion: 'op-016',
      nombreOperacion: 'Compra local',
    ),
  ];

  static final Map<String, PagoProyectadoDetalleEntity> _detalles = {
    'pp-001': PagoProyectadoDetalleEntity(
      idPagoProyectado: 'pp-001',
      titulo: 'Compra loca FEB26',
      periodo: 'Febrero 2026',
      fechaCreacion: DateTime(2026, 2, 28),
      pagado: 1000,
      pendiente: 2000,
      lineas: const [
        PagoProyectadoLineaEntity(
          idLinea: 'linea-001',
          idOperacion: 'op-016',
          nombreOperacion: 'Compra local',
          monto: 300,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-002',
          idOperacion: 'op-012',
          nombreOperacion: 'Pago Entel',
          monto: 1000,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-003',
          idOperacion: 'op-010',
          nombreOperacion: 'IGV',
          monto: 1700,
        ),
      ],
    ),
    'pp-002': PagoProyectadoDetalleEntity(
      idPagoProyectado: 'pp-002',
      titulo: 'Segunda Quincena FEB26',
      periodo: 'Febrero 2026',
      fechaCreacion: DateTime(2026, 2, 28),
      pagado: 1000,
      pendiente: 2000,
      lineas: const [
        PagoProyectadoLineaEntity(
          idLinea: 'linea-004',
          idOperacion: 'op-008',
          nombreOperacion: 'Planilla Canales',
          monto: 300,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-005',
          idOperacion: 'op-009',
          nombreOperacion: 'Planilla Angélica',
          monto: 2046,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-006',
          idOperacion: 'op-010',
          nombreOperacion: 'IGV',
          monto: 59,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-007',
          idOperacion: 'op-011',
          nombreOperacion: 'RENTA',
          monto: 1400,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-008',
          idOperacion: 'op-012',
          nombreOperacion: 'Pago Entel',
          monto: 250,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-009',
          idOperacion: 'op-013',
          nombreOperacion: 'Pago Claro Duplica',
          monto: 150,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-010',
          idOperacion: 'op-014',
          nombreOperacion: 'Agencia Marketing',
          monto: 100,
        ),
      ],
    ),
    'pp-003': PagoProyectadoDetalleEntity(
      idPagoProyectado: 'pp-003',
      titulo: 'Primera Quincena FEB26',
      periodo: 'Febrero 2026',
      fechaCreacion: DateTime(2026, 2, 20),
      pagado: 1000,
      pendiente: 2000,
      lineas: const [
        PagoProyectadoLineaEntity(
          idLinea: 'linea-011',
          idOperacion: 'op-006',
          nombreOperacion: 'Gratificación Canales',
          monto: 980,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-012',
          idOperacion: 'op-007',
          nombreOperacion: 'Gratificación Sarait',
          monto: 720,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-013',
          idOperacion: 'op-010',
          nombreOperacion: 'IGV',
          monto: 300,
        ),
      ],
    ),
    'pp-004': PagoProyectadoDetalleEntity(
      idPagoProyectado: 'pp-004',
      titulo: 'Segunda Quincena ENE26',
      periodo: 'Enero 2026',
      fechaCreacion: DateTime(2026, 1, 31),
      pagado: 1000,
      pendiente: 2000,
      lineas: const [
        PagoProyectadoLineaEntity(
          idLinea: 'linea-014',
          idOperacion: 'op-002',
          nombreOperacion: 'Alquiler Mall',
          monto: 1400,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-015',
          idOperacion: 'op-011',
          nombreOperacion: 'RENTA',
          monto: 1000,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-016',
          idOperacion: 'op-014',
          nombreOperacion: 'Agencia Marketing',
          monto: 600,
        ),
      ],
    ),
    'pp-005': PagoProyectadoDetalleEntity(
      idPagoProyectado: 'pp-005',
      titulo: 'Primera Quincena ENE26',
      periodo: 'Enero 2026',
      fechaCreacion: DateTime(2026, 1, 31),
      pagado: 1000,
      pendiente: 2000,
      lineas: const [
        PagoProyectadoLineaEntity(
          idLinea: 'linea-017',
          idOperacion: 'op-006',
          nombreOperacion: 'Gratificación Canales',
          monto: 800,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-018',
          idOperacion: 'op-007',
          nombreOperacion: 'Gratificación Sarait',
          monto: 900,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-019',
          idOperacion: 'op-010',
          nombreOperacion: 'IGV',
          monto: 1300,
        ),
      ],
    ),
    'pp-006': PagoProyectadoDetalleEntity(
      idPagoProyectado: 'pp-006',
      titulo: 'Compra externa ENE26',
      periodo: 'Enero 2026',
      fechaCreacion: DateTime(2026, 1, 31),
      pagado: 1000,
      pendiente: 2000,
      lineas: const [
        PagoProyectadoLineaEntity(
          idLinea: 'linea-020',
          idOperacion: 'op-015',
          nombreOperacion: 'Compra externa',
          monto: 900,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-021',
          idOperacion: 'op-016',
          nombreOperacion: 'Compra local',
          monto: 1100,
        ),
        PagoProyectadoLineaEntity(
          idLinea: 'linea-022',
          idOperacion: 'op-012',
          nombreOperacion: 'Pago Entel',
          monto: 1000,
        ),
      ],
    ),
  };

  static int _nextDetailIndex = 7;
  static int _nextLineIndex = 23;

  @override
  Future<List<PagoProyectadoItemEntity>> getPagosProyectados() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _detalles.values
        .map(
          (detalle) => PagoProyectadoItemEntity(
            idPagoProyectado: detalle.idPagoProyectado,
            titulo: detalle.titulo,
            periodo: detalle.periodo,
            total: detalle.totalProyectado,
            pagado: detalle.pagado,
            pendiente: detalle.pendiente,
            fechaCreacion: detalle.fechaCreacion,
          ),
        )
        .toList()
      ..sort((a, b) => b.fechaCreacion.compareTo(a.fechaCreacion));
  }

  @override
  Future<PagoProyectadoDetalleEntity> getPagoProyectadoDetalle({
    String? idPagoProyectado,
  }) async {
    await Future.delayed(const Duration(milliseconds: 450));

    if (idPagoProyectado != null && _detalles.containsKey(idPagoProyectado)) {
      return _detalles[idPagoProyectado]!;
    }

    final id = 'pp-${_nextDetailIndex.toString().padLeft(3, '0')}';
    _nextDetailIndex++;

    return PagoProyectadoDetalleEntity(
      idPagoProyectado: id,
      titulo: 'Nuevo pago proyectado',
      periodo: 'Febrero 2026',
      fechaCreacion: DateTime(2026, 2, 28),
      pagado: 0,
      pendiente: 0,
      lineas: const [],
    );
  }

  @override
  Future<List<PagoProyectadoOperacionEntity>> getOperaciones({
    String? query,
  }) async {
    await Future.delayed(const Duration(milliseconds: 220));

    final normalized = query?.trim().toLowerCase() ?? '';
    if (normalized.isEmpty) {
      return List.unmodifiable(_operaciones);
    }

    return _operaciones
        .where((item) => item.nombreOperacion.toLowerCase().contains(normalized))
        .toList();
  }

  @override
  Future<PagoProyectadoDetalleEntity> savePagoProyectado({
    required PagoProyectadoDetalleEntity detalle,
  }) async {
    await Future.delayed(const Duration(milliseconds: 550));

    final normalizedLineas = detalle.lineas
        .map(
          (linea) => PagoProyectadoLineaEntity(
            idLinea: linea.idLinea.isEmpty ? _buildNextLineId() : linea.idLinea,
            idOperacion: linea.idOperacion,
            nombreOperacion: linea.nombreOperacion,
            monto: linea.monto,
          ),
        )
        .toList();

    final stored = detalle.copyWith(lineas: normalizedLineas);
    _detalles[stored.idPagoProyectado] = stored;
    return stored;
  }

  static String _buildNextLineId() {
    final id = 'linea-${_nextLineIndex.toString().padLeft(3, '0')}';
    _nextLineIndex++;
    return id;
  }
}

