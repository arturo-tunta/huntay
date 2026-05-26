import '../entities/inventory_category_entity.dart';
import '../repositories/inventory_repository.dart';

class SaveInventoryCategoryUsecase {
  const SaveInventoryCategoryUsecase(this._repository);

  final InventoryRepository _repository;

  Future<InventoryCategoryEntity> call(InventoryCategoryEntity category) {
    return _repository.saveCategory(category);
  }
}

