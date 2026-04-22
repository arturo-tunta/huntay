import 'package:equatable/equatable.dart';

class MovimientoResumenEntity extends Equatable {
  const MovimientoResumenEntity({
    required this.saldo,
    required this.saldoInicial,
    required this.ingreso,
    required this.salida,
  });

  final double saldo;
  final double saldoInicial;
  final double ingreso;
  final double salida;

  @override
  List<Object?> get props => [saldo, saldoInicial, ingreso, salida];
}

