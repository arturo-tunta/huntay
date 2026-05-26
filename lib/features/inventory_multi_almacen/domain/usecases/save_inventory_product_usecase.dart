import '../entities/inventory_product_entity.dart';
import '../repositories/inventory_repository.dart';

class SaveInventoryProductUsecase {
  const SaveInventoryProductUsecase(this._repository);

  final InventoryRepository _repository;

  Future<InventoryProductEntity> call(InventoryProductEntity product) {
    return _repository.saveProduct(product);
  }
}

