import '../entities/inventory_catalog_snapshot_entity.dart';
import '../repositories/inventory_repository.dart';

class LoadInventoryCatalogUsecase {
  const LoadInventoryCatalogUsecase(this._repository);

  final InventoryRepository _repository;

  Future<InventoryCatalogSnapshotEntity> call({
    String? categoryId,
    String query = '',
  }) {
    return _repository.loadCatalog(categoryId: categoryId, query: query);
  }
}

