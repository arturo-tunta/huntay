import '../entities/inventory_category_entity.dart';
import '../entities/inventory_catalog_snapshot_entity.dart';
import '../entities/inventory_product_entity.dart';

abstract class InventoryRepository {
  Future<InventoryCatalogSnapshotEntity> loadCatalog({
    String? categoryId,
    String query,
  });

  Future<List<InventoryCategoryEntity>> getCategories();

  Future<List<InventoryProductEntity>> getProducts();

  Future<InventoryCategoryEntity> saveCategory(InventoryCategoryEntity category);

  Future<InventoryProductEntity> saveProduct(InventoryProductEntity product);

  Future<void> toggleCategoryStatus(String idCategoriaProducto);

  Future<void> toggleProductStatus(String idProductoBase);
}

