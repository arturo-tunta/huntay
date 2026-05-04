import '../entities/movimiento_detalle_entity.dart';
import '../repositories/movimiento_diario_repository.dart';

class GetMovimientoDetalleUsecase {
  const GetMovimientoDetalleUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<MovimientoDetalleEntity> call({required String idMovimientoFinanciero}) {
    return _repository.getMovimientoDetalle(
      idMovimientoFinanciero: idMovimientoFinanciero,
    );
  }
}

