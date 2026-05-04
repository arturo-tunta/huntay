import '../entities/cuenta_bancaria_entity.dart';
import '../repositories/movimiento_diario_repository.dart';

class GetCuentasBancariasUsecase {
  const GetCuentasBancariasUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<List<CuentaBancariaEntity>> call() {
    return _repository.getCuentasBancarias();
  }
}

