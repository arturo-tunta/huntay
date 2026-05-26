import 'inventory_category_entity.dart';
import 'inventory_product_entity.dart';
import 'inventory_store_entity.dart';
import 'package:equatable/equatable.dart';

class InventoryCatalogSnapshotEntity extends Equatable {
  const InventoryCatalogSnapshotEntity({
    required this.categories,
    required this.products,
    required this.stores,
  });

  final List<InventoryCategoryEntity> categories;
  final List<InventoryProductEntity> products;
  final List<InventoryStoreEntity> stores;

  @override
  List<Object?> get props => [categories, products, stores];
}

