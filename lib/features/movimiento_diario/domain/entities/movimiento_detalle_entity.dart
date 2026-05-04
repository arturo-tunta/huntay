import 'package:equatable/equatable.dart';

class MovimientoDetalleEntity extends Equatable {
  const MovimientoDetalleEntity({
    required this.idMovimientoFinanciero,
    required this.montoTotalMonedaLocal,
    required this.nombreOperacion,
    required this.fechaHoraMovimiento,
    required this.nombreBanco,
    required this.nombreUsuario,
    required this.notas,
    this.respaldoDigitalNombre,
  });

  final String idMovimientoFinanciero;
  final double montoTotalMonedaLocal;
  final String nombreOperacion;
  final DateTime fechaHoraMovimiento;
  final String nombreBanco;
  final String nombreUsuario;
  final String notas;
  final String? respaldoDigitalNombre;

  @override
  List<Object?> get props => [
        idMovimientoFinanciero,
        montoTotalMonedaLocal,
        nombreOperacion,
        fechaHoraMovimiento,
        nombreBanco,
        nombreUsuario,
        notas,
        respaldoDigitalNombre,
      ];
}

