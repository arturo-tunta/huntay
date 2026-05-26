import 'package:equatable/equatable.dart';

import '../../domain/entities/inventory_category_entity.dart';
import '../../domain/entities/inventory_product_entity.dart';

abstract class InventoryCatalogEvent extends Equatable {
  const InventoryCatalogEvent();

  @override
  List<Object?> get props => [];
}

class InventoryCatalogRequested extends InventoryCatalogEvent {
  const InventoryCatalogRequested();
}

class InventoryCatalogQueryChanged extends InventoryCatalogEvent {
  const InventoryCatalogQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

class InventoryCatalogCategoryChanged extends InventoryCatalogEvent {
  const InventoryCatalogCategoryChanged(this.categoryId);

  final String? categoryId;

  @override
  List<Object?> get props => [categoryId];
}

class InventoryProductSaveRequested extends InventoryCatalogEvent {
  const InventoryProductSaveRequested(this.product);

  final InventoryProductEntity product;

  @override
  List<Object?> get props => [product];
}

class InventoryCategorySaveRequested extends InventoryCatalogEvent {
  const InventoryCategorySaveRequested(this.category);

  final InventoryCategoryEntity category;

  @override
  List<Object?> get props => [category];
}

