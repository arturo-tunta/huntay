import 'package:equatable/equatable.dart';

import 'operacion_caja_entity.dart';

class MovimientoFinancieroEntity extends Equatable {
  const MovimientoFinancieroEntity({
    required this.idMovimientoFinanciero,
    required this.idUsuarioRegistra,
    required this.idCuentaBancariaAfectada,
    required this.idOperacionCajaConcepto,
    required this.descripcionConceptoMovimiento,
    required this.fechaHoraMovimiento,
    required this.montoTotalMonedaLocal,
    required this.codigoMonedaOriginal,
    required this.estadoMovimiento,
    required this.tipoMovimiento,
    this.comentario,
  });

  final String idMovimientoFinanciero;
  final String idUsuarioRegistra;
  final String idCuentaBancariaAfectada;
  final String idOperacionCajaConcepto;
  final String descripcionConceptoMovimiento;
  final DateTime fechaHoraMovimiento;
  final double montoTotalMonedaLocal;
  final String codigoMonedaOriginal;
  final String estadoMovimiento;
  final TipoMovimientoFinanciero tipoMovimiento;
  final String? comentario;

  bool get esIngreso => tipoMovimiento == TipoMovimientoFinanciero.ingreso;
  bool get tieneComentario => comentario != null && comentario!.trim().isNotEmpty;

  @override
  List<Object?> get props => [
        idMovimientoFinanciero,
        idUsuarioRegistra,
        idCuentaBancariaAfectada,
        idOperacionCajaConcepto,
        descripcionConceptoMovimiento,
        fechaHoraMovimiento,
        montoTotalMonedaLocal,
        codigoMonedaOriginal,
        estadoMovimiento,
        tipoMovimiento,
        comentario,
      ];
}
