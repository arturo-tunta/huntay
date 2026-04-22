import '../entities/movimiento_diario_snapshot_entity.dart';
import '../repositories/movimiento_diario_repository.dart';

class GetMovimientoDiarioSnapshotUsecase {
  const GetMovimientoDiarioSnapshotUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<MovimientoDiarioSnapshotEntity> call({required String idPeriodo}) {
    return _repository.getSnapshotByPeriodo(idPeriodo: idPeriodo);
  }
}
