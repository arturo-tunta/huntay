import '../repositories/movimiento_diario_repository.dart';

class DeleteMovimientoDiarioUsecase {
  const DeleteMovimientoDiarioUsecase(this._repository);

  final MovimientoDiarioRepository _repository;

  Future<void> call({required String idMovimientoFinanciero}) {
    return _repository.deleteMovimiento(
      idMovimientoFinanciero: idMovimientoFinanciero,
    );
  }
}

