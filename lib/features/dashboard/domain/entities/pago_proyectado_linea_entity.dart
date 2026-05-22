import 'package:equatable/equatable.dart';

class PagoProyectadoLineaEntity extends Equatable {
  const PagoProyectadoLineaEntity({
    required this.idLinea,
    required this.idOperacion,
    required this.nombreOperacion,
    required this.monto,
  });

  final String idLinea;
  final String idOperacion;
  final String nombreOperacion;
  final double monto;

  @override
  List<Object?> get props => [idLinea, idOperacion, nombreOperacion, monto];
}

