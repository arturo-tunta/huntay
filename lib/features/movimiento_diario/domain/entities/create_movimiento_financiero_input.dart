import 'package:equatable/equatable.dart';

class CreateMovimientoFinancieroInput extends Equatable {
  const CreateMovimientoFinancieroInput({
    required this.idPeriodo,
    required this.idUsuarioRegistra,
    required this.idCuentaBancariaAfectada,
    required this.idOperacionCajaConcepto,
    required this.fechaHoraMovimiento,
    required this.montoTotalMonedaLocal,
    this.descripcionConceptoMovimiento,
    this.urlComprobanteAdjunto,
    this.comentario,
  });

  final String idPeriodo;
  final String idUsuarioRegistra;
  final String idCuentaBancariaAfectada;
  final String idOperacionCajaConcepto;
  final DateTime fechaHoraMovimiento;
  final double montoTotalMonedaLocal;
  final String? descripcionConceptoMovimiento;
  final String? urlComprobanteAdjunto;
  final String? comentario;

  @override
  List<Object?> get props => [
        idPeriodo,
        idUsuarioRegistra,
        idCuentaBancariaAfectada,
        idOperacionCajaConcepto,
        fechaHoraMovimiento,
        montoTotalMonedaLocal,
        descripcionConceptoMovimiento,
        urlComprobanteAdjunto,
        comentario,
      ];
}

