import 'package:equatable/equatable.dart';

enum TipoMovimientoFinanciero { ingreso, egreso }

class OperacionCajaEntity extends Equatable {
  const OperacionCajaEntity({
    required this.idOperacionCaja,
    required this.nombreOperacionCaja,
    required this.tipoMovimientoFinanciero,
    required this.colorEtiquetaUi,
    required this.moduloOrigenOperacion,
    required this.estadoOperacionActiva,
  });

  final String idOperacionCaja;
  final String nombreOperacionCaja;
  final TipoMovimientoFinanciero tipoMovimientoFinanciero;
  final String colorEtiquetaUi;
  final String moduloOrigenOperacion;
  final bool estadoOperacionActiva;

  @override
  List<Object?> get props => [
        idOperacionCaja,
        nombreOperacionCaja,
        tipoMovimientoFinanciero,
        colorEtiquetaUi,
        moduloOrigenOperacion,
        estadoOperacionActiva,
      ];
}

