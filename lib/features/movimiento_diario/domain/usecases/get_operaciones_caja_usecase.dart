import '../entities/operacion_caja_entity.dart';
import '../repositories/movimiento_diario_repository.dart';

class GetOperacionesCajaUsecase {
  const GetOperacionesCajaUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<List<OperacionCajaEntity>> call() {
    return _repository.getOperacionesCaja();
  }
}

