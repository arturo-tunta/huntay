import '../entities/create_movimiento_financiero_input.dart';
import '../repositories/movimiento_diario_repository.dart';

class CreateMovimientoFinancieroUsecase {
  const CreateMovimientoFinancieroUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<void> call({required CreateMovimientoFinancieroInput input}) {
    return _repository.createMovimiento(input: input);
  }
}

