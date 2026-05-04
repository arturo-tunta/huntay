import '../../domain/entities/cuenta_bancaria_entity.dart';
import '../../domain/entities/create_movimiento_financiero_input.dart';
import '../../domain/entities/movimiento_diario_snapshot_entity.dart';
import '../../domain/entities/movimiento_detalle_entity.dart';
import '../../domain/entities/movimiento_financiero_entity.dart';
import '../../domain/entities/movimiento_periodo_entity.dart';
import '../../domain/entities/movimiento_resumen_entity.dart';
import '../../domain/entities/operacion_caja_entity.dart';
import '../../domain/repositories/movimiento_diario_repository.dart';

class MovimientoDiarioRepositoryImpl implements MovimientoDiarioRepository {
  static const _idPeriodoFebrero2026 = 'periodo-2026-02';

  static final List<MovimientoPeriodoEntity> _periodos = [
    const MovimientoPeriodoEntity(
      idPeriodo: _idPeriodoFebrero2026,
      etiquetaUi: 'Febrero 2026',
      month: 2,
      year: 2026,
    ),
    const MovimientoPeriodoEntity(
      idPeriodo: 'periodo-2026-01',
      etiquetaUi: 'Enero 2026',
      month: 1,
      year: 2026,
    ),
    const MovimientoPeriodoEntity(
      idPeriodo: 'periodo-2025-12',
      etiquetaUi: 'Diciembre 2025',
      month: 12,
      year: 2025,
    ),
  ];

  static const CuentaBancariaEntity _cuentaBase = CuentaBancariaEntity(
    idCuentaBancaria: 'bank-001',
    nombreCuentaBancaria: 'BCP Corriente',
    tipoCuentaBancaria: 'Corriente',
    montoSaldoInicial: 5687.57,
    codigoMonedaCuenta: 'PEN',
  );

  static final List<CuentaBancariaEntity> _cuentasBancarias = [
    _cuentaBase,
    const CuentaBancariaEntity(
      idCuentaBancaria: 'bank-002',
      nombreCuentaBancaria: 'BBVA Recaudacion',
      tipoCuentaBancaria: 'Corriente',
      montoSaldoInicial: 4200.0,
      codigoMonedaCuenta: 'PEN',
    ),
  ];

  static const Map<String, String> _usuariosById = {
    'uuid-seg-001': 'Administrador Principal',
    'uuid-seg-002': 'Juan Carlos Mamani',
    'uuid-seg-003': 'Pedro Quispe Flores',
  };

  static final List<OperacionCajaEntity> _operaciones = [
    const OperacionCajaEntity(
      idOperacionCaja: 'op-inicial',
      nombreOperacionCaja: 'Saldo Inicial',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.ingreso,
      colorEtiquetaUi: '#757575',
      moduloOrigenOperacion: 'GENERAL',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-alquiler',
      nombreOperacionCaja: 'Alquiler Mall',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.egreso,
      colorEtiquetaUi: '#E1251B',
      moduloOrigenOperacion: 'GENERAL',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-efectivo',
      nombreOperacionCaja: 'Venta efectivo',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.ingreso,
      colorEtiquetaUi: '#0B7A4B',
      moduloOrigenOperacion: 'VENTA',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-tarjeta',
      nombreOperacionCaja: 'Venta tarjeta',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.ingreso,
      colorEtiquetaUi: '#0B7A4B',
      moduloOrigenOperacion: 'VENTA',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-qr',
      nombreOperacionCaja: 'Venta QR',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.ingreso,
      colorEtiquetaUi: '#0B7A4B',
      moduloOrigenOperacion: 'VENTA',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-entel',
      nombreOperacionCaja: 'Pago Entel',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.egreso,
      colorEtiquetaUi: '#E1251B',
      moduloOrigenOperacion: 'GENERAL',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-compra',
      nombreOperacionCaja: 'Compra Local',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.egreso,
      colorEtiquetaUi: '#E1251B',
      moduloOrigenOperacion: 'INVENTARIO',
      estadoOperacionActiva: true,
    ),
    const OperacionCajaEntity(
      idOperacionCaja: 'op-marketing',
      nombreOperacionCaja: 'Marketing FB',
      tipoMovimientoFinanciero: TipoMovimientoFinanciero.egreso,
      colorEtiquetaUi: '#E1251B',
      moduloOrigenOperacion: 'GENERAL',
      estadoOperacionActiva: true,
    ),
  ];

  static final Map<String, List<MovimientoFinancieroEntity>> _movimientosByPeriodo = {
    _idPeriodoFebrero2026: [
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-001',
        idUsuarioRegistra: 'uuid-seg-001',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-inicial',
        descripcionConceptoMovimiento: 'Saldo Inicial',
        fechaHoraMovimiento: DateTime(2025, 3, 1, 9, 0),
        montoTotalMonedaLocal: 1002.5,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
        comentario: 'Ajuste inicial del periodo.',
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-002',
        idUsuarioRegistra: 'uuid-seg-001',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-alquiler',
        descripcionConceptoMovimiento: 'Alquiler Mall',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 11, 30),
        montoTotalMonedaLocal: 1963.56,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.egreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-003',
        idUsuarioRegistra: 'uuid-seg-002',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-efectivo',
        descripcionConceptoMovimiento: 'Venta efectivo',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 12, 15),
        montoTotalMonedaLocal: 1002,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-004',
        idUsuarioRegistra: 'uuid-seg-002',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-tarjeta',
        descripcionConceptoMovimiento: 'Venta tarjeta',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 13, 0),
        montoTotalMonedaLocal: 2000.5,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-005',
        idUsuarioRegistra: 'uuid-seg-002',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-qr',
        descripcionConceptoMovimiento: 'Venta QR',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 15, 0),
        montoTotalMonedaLocal: 140,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-006',
        idUsuarioRegistra: 'uuid-seg-001',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-entel',
        descripcionConceptoMovimiento: 'Pago Entel',
        fechaHoraMovimiento: DateTime(2025, 3, 22, 10, 30),
        montoTotalMonedaLocal: 80,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.egreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-007',
        idUsuarioRegistra: 'uuid-seg-001',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-compra',
        descripcionConceptoMovimiento: 'Compra Local',
        fechaHoraMovimiento: DateTime(2025, 3, 22, 11, 10),
        montoTotalMonedaLocal: 400,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.egreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-008',
        idUsuarioRegistra: 'uuid-seg-001',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-marketing',
        descripcionConceptoMovimiento: 'Marketing FB',
        fechaHoraMovimiento: DateTime(2025, 3, 22, 13, 40),
        montoTotalMonedaLocal: 150,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.egreso,
        comentario: 'Campana puntual del fin de semana.',
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-009',
        idUsuarioRegistra: 'uuid-seg-002',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-efectivo',
        descripcionConceptoMovimiento: 'Venta efectivo',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 16, 30),
        montoTotalMonedaLocal: 890.5,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-010',
        idUsuarioRegistra: 'uuid-seg-002',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-tarjeta',
        descripcionConceptoMovimiento: 'Venta tarjeta',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 17, 20),
        montoTotalMonedaLocal: 480,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-011',
        idUsuarioRegistra: 'uuid-seg-002',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-qr',
        descripcionConceptoMovimiento: 'Venta QR',
        fechaHoraMovimiento: DateTime(2025, 3, 12, 18, 0),
        montoTotalMonedaLocal: 890,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.ingreso,
      ),
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-012',
        idUsuarioRegistra: 'uuid-seg-001',
        idCuentaBancariaAfectada: _cuentaBase.idCuentaBancaria,
        idOperacionCajaConcepto: 'op-compra',
        descripcionConceptoMovimiento: 'Compra Local',
        fechaHoraMovimiento: DateTime(2025, 3, 22, 19, 0),
        montoTotalMonedaLocal: 760,
        codigoMonedaOriginal: 'PEN',
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: TipoMovimientoFinanciero.egreso,
      ),
    ],
    'periodo-2026-01': [],
    'periodo-2025-12': [],
  };

  @override
  Future<List<MovimientoPeriodoEntity>> getPeriodos() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<MovimientoPeriodoEntity>.from(_periodos);
  }

  @override
  Future<MovimientoDiarioSnapshotEntity> getSnapshotByPeriodo({
    required String idPeriodo,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final periodo = _periodos.firstWhere(
      (p) => p.idPeriodo == idPeriodo,
      orElse: () => _periodos.first,
    );

    final movimientos =
        List<MovimientoFinancieroEntity>.from(_movimientosByPeriodo[idPeriodo] ?? const []);

    final ingreso = movimientos
        .where((m) => m.tipoMovimiento == TipoMovimientoFinanciero.ingreso)
        .fold<double>(0, (acc, m) => acc + m.montoTotalMonedaLocal);

    final salida = movimientos
        .where((m) => m.tipoMovimiento == TipoMovimientoFinanciero.egreso)
        .fold<double>(0, (acc, m) => acc + m.montoTotalMonedaLocal);

    final saldo = _cuentaBase.montoSaldoInicial + ingreso - salida;

    return MovimientoDiarioSnapshotEntity(
      periodo: periodo,
      resumen: MovimientoResumenEntity(
        saldo: saldo,
        saldoInicial: _cuentaBase.montoSaldoInicial,
        ingreso: ingreso,
        salida: salida,
      ),
      movimientos: movimientos,
    );
  }

  @override
  Future<void> deleteMovimiento({required String idMovimientoFinanciero}) async {
    await Future.delayed(const Duration(milliseconds: 220));

    for (final key in _movimientosByPeriodo.keys) {
      final list = _movimientosByPeriodo[key];
      if (list == null) continue;
      list.removeWhere((m) => m.idMovimientoFinanciero == idMovimientoFinanciero);
    }
  }

  @override
  Future<List<OperacionCajaEntity>> getOperacionesCaja() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _operaciones
        .where((item) => item.estadoOperacionActiva)
        .toList(growable: false);
  }

  @override
  Future<List<CuentaBancariaEntity>> getCuentasBancarias() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List<CuentaBancariaEntity>.from(_cuentasBancarias);
  }

  @override
  Future<void> createMovimiento({
    required CreateMovimientoFinancieroInput input,
  }) async {
    await Future.delayed(const Duration(milliseconds: 320));

    final operacion = findOperacion(input.idOperacionCajaConcepto);
    if (operacion == null || !operacion.estadoOperacionActiva) {
      throw StateError('La operacion seleccionada no esta disponible.');
    }

    final cuenta = _cuentasBancarias.where(
      (item) => item.idCuentaBancaria == input.idCuentaBancariaAfectada,
    );

    if (cuenta.isEmpty) {
      throw StateError('La cuenta bancaria seleccionada no existe.');
    }

    final list = _movimientosByPeriodo.putIfAbsent(input.idPeriodo, () => []);
    list.add(
      MovimientoFinancieroEntity(
        idMovimientoFinanciero: 'mov-${DateTime.now().microsecondsSinceEpoch}',
        idUsuarioRegistra: input.idUsuarioRegistra,
        idCuentaBancariaAfectada: input.idCuentaBancariaAfectada,
        idOperacionCajaConcepto: input.idOperacionCajaConcepto,
        descripcionConceptoMovimiento:
            input.descripcionConceptoMovimiento ?? operacion.nombreOperacionCaja,
        fechaHoraMovimiento: input.fechaHoraMovimiento,
        montoTotalMonedaLocal: input.montoTotalMonedaLocal,
        codigoMonedaOriginal: cuenta.first.codigoMonedaCuenta,
        estadoMovimiento: 'ACTIVO',
        tipoMovimiento: operacion.tipoMovimientoFinanciero,
        comentario: input.comentario,
      ),
    );
  }

  @override
  Future<MovimientoDetalleEntity> getMovimientoDetalle({
    required String idMovimientoFinanciero,
  }) async {
    await Future.delayed(const Duration(milliseconds: 250));

    MovimientoFinancieroEntity? movimiento;
    for (final list in _movimientosByPeriodo.values) {
      for (final item in list) {
        if (item.idMovimientoFinanciero == idMovimientoFinanciero) {
          movimiento = item;
          break;
        }
      }
      if (movimiento != null) break;
    }

    if (movimiento == null) {
      throw StateError('No se encontro el movimiento seleccionado.');
    }

    final operacion = findOperacion(movimiento.idOperacionCajaConcepto);
    final cuenta = _cuentasBancarias.firstWhere(
      (item) => item.idCuentaBancaria == movimiento!.idCuentaBancariaAfectada,
      orElse: () => _cuentaBase,
    );

    return MovimientoDetalleEntity(
      idMovimientoFinanciero: movimiento.idMovimientoFinanciero,
      montoTotalMonedaLocal: movimiento.montoTotalMonedaLocal,
      nombreOperacion:
          operacion?.nombreOperacionCaja ?? movimiento.descripcionConceptoMovimiento,
      fechaHoraMovimiento: movimiento.fechaHoraMovimiento,
      nombreBanco: cuenta.nombreCuentaBancaria,
      nombreUsuario:
          _usuariosById[movimiento.idUsuarioRegistra] ?? movimiento.idUsuarioRegistra,
      notas: movimiento.comentario ?? 'Sin notas registradas.',
      respaldoDigitalNombre: 'Comprobante_${movimiento.idMovimientoFinanciero}.jpg',
    );
  }

  OperacionCajaEntity? findOperacion(String idOperacionCaja) {
    for (final op in _operaciones) {
      if (op.idOperacionCaja == idOperacionCaja) return op;
    }
    return null;
  }
}

