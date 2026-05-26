import 'package:equatable/equatable.dart';

import '../../domain/entities/inventory_category_entity.dart';
import '../../domain/entities/inventory_catalog_snapshot_entity.dart';
import '../../domain/entities/inventory_product_entity.dart';
import '../../domain/entities/inventory_store_entity.dart';

enum InventoryCatalogStatus { initial, loading, loaded, saving, failure }

class InventoryCatalogState extends Equatable {
  const InventoryCatalogState({
    this.status = InventoryCatalogStatus.initial,
    this.categories = const [],
    this.products = const [],
    this.stores = const [],
    this.query = '',
    this.selectedCategoryId,
    this.message,
    this.latestSnapshot,
  });

  final InventoryCatalogStatus status;
  final List<InventoryCategoryEntity> categories;
  final List<InventoryProductEntity> products;
  final List<InventoryStoreEntity> stores;
  final String query;
  final String? selectedCategoryId;
  final String? message;
  final InventoryCatalogSnapshotEntity? latestSnapshot;

  factory InventoryCatalogState.fromSnapshot(
    InventoryCatalogSnapshotEntity snapshot, {
    String query = '',
    String? selectedCategoryId,
    String? message,
  }) {
    return InventoryCatalogState(
      status: InventoryCatalogStatus.loaded,
      categories: snapshot.categories,
      products: snapshot.products,
      stores: snapshot.stores,
      query: query,
      selectedCategoryId: selectedCategoryId,
      message: message,
      latestSnapshot: snapshot,
    );
  }

  InventoryCatalogState copyWith({
    InventoryCatalogStatus? status,
    List<InventoryCategoryEntity>? categories,
    List<InventoryProductEntity>? products,
    List<InventoryStoreEntity>? stores,
    String? query,
    String? selectedCategoryId,
    String? message,
    InventoryCatalogSnapshotEntity? latestSnapshot,
    bool clearMessage = false,
  }) {
    return InventoryCatalogState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      products: products ?? this.products,
      stores: stores ?? this.stores,
      query: query ?? this.query,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      message: clearMessage ? null : (message ?? this.message),
      latestSnapshot: latestSnapshot ?? this.latestSnapshot,
    );
  }

  @override
  List<Object?> get props => [
        status,
        categories,
        products,
        stores,
        query,
        selectedCategoryId,
        message,
        latestSnapshot,
      ];
}

