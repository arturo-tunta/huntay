import 'package:equatable/equatable.dart';

class MovimientoPeriodoEntity extends Equatable {
  const MovimientoPeriodoEntity({
    required this.idPeriodo,
    required this.etiquetaUi,
    required this.month,
    required this.year,
  });

  final String idPeriodo;
  final String etiquetaUi;
  final int month;
  final int year;

  @override
  List<Object?> get props => [idPeriodo, etiquetaUi, month, year];
}

