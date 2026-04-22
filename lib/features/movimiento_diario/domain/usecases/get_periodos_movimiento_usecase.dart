import '../entities/movimiento_periodo_entity.dart';
import '../repositories/movimiento_diario_repository.dart';

class GetPeriodosMovimientoUsecase {
  const GetPeriodosMovimientoUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<List<MovimientoPeriodoEntity>> call() {
    return _repository.getPeriodos();
  }
}
