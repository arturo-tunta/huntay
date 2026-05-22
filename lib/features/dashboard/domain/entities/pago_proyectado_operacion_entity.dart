import 'package:equatable/equatable.dart';

class PagoProyectadoOperacionEntity extends Equatable {
  const PagoProyectadoOperacionEntity({
    required this.idOperacion,
    required this.nombreOperacion,
  });

  final String idOperacion;
  final String nombreOperacion;

  @override
  List<Object?> get props => [idOperacion, nombreOperacion];
}

