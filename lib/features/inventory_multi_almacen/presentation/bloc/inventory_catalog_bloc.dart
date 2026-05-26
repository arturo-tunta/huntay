import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/load_inventory_catalog_usecase.dart';
import '../../domain/usecases/save_inventory_category_usecase.dart';
import '../../domain/usecases/save_inventory_product_usecase.dart';
import 'inventory_catalog_event.dart';
import 'inventory_catalog_state.dart';

class InventoryCatalogBloc
    extends Bloc<InventoryCatalogEvent, InventoryCatalogState> {
  InventoryCatalogBloc({
    required LoadInventoryCatalogUsecase loadCatalog,
    required SaveInventoryCategoryUsecase saveCategory,
    required SaveInventoryProductUsecase saveProduct,
  })  : _loadCatalog = loadCatalog,
        _saveCategory = saveCategory,
        _saveProduct = saveProduct,
        super(const InventoryCatalogState()) {
    on<InventoryCatalogRequested>(_onRequested);
    on<InventoryCatalogQueryChanged>(_onQueryChanged);
    on<InventoryCatalogCategoryChanged>(_onCategoryChanged);
    on<InventoryProductSaveRequested>(_onProductSaveRequested);
    on<InventoryCategorySaveRequested>(_onCategorySaveRequested);
  }

  final LoadInventoryCatalogUsecase _loadCatalog;
  final SaveInventoryCategoryUsecase _saveCategory;
  final SaveInventoryProductUsecase _saveProduct;


  Future<void> _onRequested(
    InventoryCatalogRequested event,
    Emitter<InventoryCatalogState> emit,
  ) async {
    emit(state.copyWith(status: InventoryCatalogStatus.loading));
    try {
      final snapshot = await _loadCatalog(
        categoryId: state.selectedCategoryId,
        query: state.query,
      );
      emit(InventoryCatalogState.fromSnapshot(
        snapshot,
        query: state.query,
        selectedCategoryId: state.selectedCategoryId,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: InventoryCatalogStatus.failure,
        message: e.toString(),
      ));
    }
  }

  Future<void> _reload(Emitter<InventoryCatalogState> emit) async {
    final snapshot = await _loadCatalog(
      categoryId: state.selectedCategoryId,
      query: state.query,
    );
    emit(InventoryCatalogState.fromSnapshot(
      snapshot,
      query: state.query,
      selectedCategoryId: state.selectedCategoryId,
    ));
  }

  Future<void> _onQueryChanged(
    InventoryCatalogQueryChanged event,
    Emitter<InventoryCatalogState> emit,
  ) async {
    emit(state.copyWith(query: event.query));
    await _onRequested(const InventoryCatalogRequested(), emit);
  }

  Future<void> _onCategoryChanged(
    InventoryCatalogCategoryChanged event,
    Emitter<InventoryCatalogState> emit,
  ) async {
    emit(state.copyWith(selectedCategoryId: event.categoryId));
    await _onRequested(const InventoryCatalogRequested(), emit);
  }

  Future<void> _onProductSaveRequested(
    InventoryProductSaveRequested event,
    Emitter<InventoryCatalogState> emit,
  ) async {
    emit(state.copyWith(status: InventoryCatalogStatus.saving));
    try {
      await _saveProduct(event.product);
      await _reload(emit);
      emit(state.copyWith(
        status: InventoryCatalogStatus.loaded,
        message: 'Producto guardado correctamente.',
      ));
    } catch (e) {
      emit(state.copyWith(
        status: InventoryCatalogStatus.failure,
        message: e.toString(),
      ));
    }
  }

  Future<void> _onCategorySaveRequested(
    InventoryCategorySaveRequested event,
    Emitter<InventoryCatalogState> emit,
  ) async {
    emit(state.copyWith(status: InventoryCatalogStatus.saving));
    try {
      await _saveCategory(event.category);
      await _reload(emit);
      emit(state.copyWith(
        status: InventoryCatalogStatus.loaded,
        message: 'Categoría guardada correctamente.',
      ));
    } catch (e) {
      emit(state.copyWith(
        status: InventoryCatalogStatus.failure,
        message: e.toString(),
      ));
    }
  }
}

