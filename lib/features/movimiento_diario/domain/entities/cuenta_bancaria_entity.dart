import 'package:equatable/equatable.dart';

class CuentaBancariaEntity extends Equatable {
  const CuentaBancariaEntity({
    required this.idCuentaBancaria,
    required this.nombreCuentaBancaria,
    required this.tipoCuentaBancaria,
    required this.montoSaldoInicial,
    required this.codigoMonedaCuenta,
  });

  final String idCuentaBancaria;
  final String nombreCuentaBancaria;
  final String tipoCuentaBancaria;
  final double montoSaldoInicial;
  final String codigoMonedaCuenta;

  @override
  List<Object?> get props => [
        idCuentaBancaria,
        nombreCuentaBancaria,
        tipoCuentaBancaria,
        montoSaldoInicial,
        codigoMonedaCuenta,
      ];
}

