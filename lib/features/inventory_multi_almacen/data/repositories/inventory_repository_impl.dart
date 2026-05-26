import 'package:huntay/features/user_management/data/mocks/create_user_permissions_mock.dart';

import '../../domain/entities/inventory_category_entity.dart';
import '../../domain/entities/inventory_catalog_snapshot_entity.dart';
import '../../domain/entities/inventory_product_entity.dart';
import '../../domain/entities/inventory_stock_entity.dart';
import '../../domain/entities/inventory_store_entity.dart';
import '../../domain/repositories/inventory_repository.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  static final List<InventoryStoreEntity> _stores = [
    for (final store in kCreateUserStoreOptions)
      InventoryStoreEntity(
        idAlmacenSucursal: store.idAlmacenSucursal,
        nombreAlmacenSucursal: store.nombreAlmacenSucursal,
        estadoAlmacenActivo: true,
      ),
  ];

  static final List<InventoryCategoryEntity> _categories = [
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-001',
      codigoCategoria: 'CAAU',
      nombreCategoria: 'CARCASAS AUDI',
      descripcionCategoria: '',
      idCuentaContableAsociada: '1002',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-002',
      codigoCategoria: 'OEM',
      nombreCategoria: 'OEM',
      descripcionCategoria: '',
      idCuentaContableAsociada: '1963',
      estadoCategoriaActiva: false,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-003',
      codigoCategoria: 'TUPER',
      nombreCategoria: 'TUERCAS Y PERNOS',
      descripcionCategoria: '',
      idCuentaContableAsociada: '1002',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-004',
      codigoCategoria: 'LLAV',
      nombreCategoria: 'LLAVEROS',
      descripcionCategoria: '',
      idCuentaContableAsociada: '2000.5',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-005',
      codigoCategoria: 'CERR',
      nombreCategoria: 'CERRADURAS',
      descripcionCategoria: '',
      idCuentaContableAsociada: '140',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-006',
      codigoCategoria: 'ALA',
      nombreCategoria: 'ALARMAS',
      descripcionCategoria: '',
      idCuentaContableAsociada: '80',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-007',
      codigoCategoria: 'CERRE',
      nombreCategoria: 'CERRADURAS ELECTR',
      descripcionCategoria: '',
      idCuentaContableAsociada: '400',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-008',
      codigoCategoria: 'ALA',
      nombreCategoria: 'ALARMAS',
      descripcionCategoria: '',
      idCuentaContableAsociada: '150',
      estadoCategoriaActiva: false,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-009',
      codigoCategoria: 'SER',
      nombreCategoria: 'SERVICIO',
      descripcionCategoria: '',
      idCuentaContableAsociada: '890',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-010',
      codigoCategoria: 'PIL',
      nombreCategoria: 'PILAS',
      descripcionCategoria: '',
      idCuentaContableAsociada: '480',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-011',
      codigoCategoria: 'FUNDK',
      nombreCategoria: 'FUNDA KIA',
      descripcionCategoria: '',
      idCuentaContableAsociada: '890',
      estadoCategoriaActiva: true,
    ),
    const InventoryCategoryEntity(
      idCategoriaProducto: 'cat-012',
      codigoCategoria: 'CXHORS',
      nombreCategoria: 'CONTROLES XHORSE',
      descripcionCategoria: '',
      idCuentaContableAsociada: '760',
      estadoCategoriaActiva: false,
    ),
  ];

  static final List<InventoryProductEntity> _products = [
    InventoryProductEntity(
      idProductoBase: 'prod-001',
      codigoSkuProducto: 'COD0093',
      idCategoriaProducto: 'cat-001',
      tipoItemProductoOServicio: 'PRODUCTO',
      nombreComercialProducto: 'Nombre del producto 1',
      tipoImpuestoIgv: 'GRAVADO',
      unidadMedidaVenta: 'UND',
      urlFotoProducto: '',
      estadoProductoActivo: true,
      stockPorAlmacen: const [
        InventoryStockEntity(
          idAlmacenSucursal: 'store-001',
          nombreAlmacenSucursal: 'Mall del sur',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 34,
          cantidadStockMinimoAlerta: 34,
        ),
        InventoryStockEntity(
          idAlmacenSucursal: 'store-002',
          nombreAlmacenSucursal: 'Plaza norte',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 12,
          cantidadStockMinimoAlerta: 12,
        ),
        InventoryStockEntity(
          idAlmacenSucursal: 'store-003',
          nombreAlmacenSucursal: 'Jockey plaza',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 132,
          cantidadStockMinimoAlerta: 132,
        ),
      ],
    ),
    InventoryProductEntity(
      idProductoBase: 'prod-002',
      codigoSkuProducto: 'COD0094',
      idCategoriaProducto: 'cat-002',
      tipoItemProductoOServicio: 'SERVICIO',
      nombreComercialProducto: 'Servicio 1',
      tipoImpuestoIgv: 'GRAVADO',
      unidadMedidaVenta: 'UND',
      urlFotoProducto: '',
      estadoProductoActivo: true,
      stockPorAlmacen: const [
        InventoryStockEntity(
          idAlmacenSucursal: 'store-001',
          nombreAlmacenSucursal: 'Mall del sur',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 34,
          cantidadStockMinimoAlerta: 34,
        ),
        InventoryStockEntity(
          idAlmacenSucursal: 'store-002',
          nombreAlmacenSucursal: 'Plaza norte',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 12,
          cantidadStockMinimoAlerta: 12,
        ),
      ],
    ),
    InventoryProductEntity(
      idProductoBase: 'prod-003',
      codigoSkuProducto: 'COD0095',
      idCategoriaProducto: 'cat-003',
      tipoItemProductoOServicio: 'PRODUCTO',
      nombreComercialProducto: 'Nombre del producto 2',
      tipoImpuestoIgv: 'EXONERADO',
      unidadMedidaVenta: 'UND',
      urlFotoProducto: '',
      estadoProductoActivo: true,
      stockPorAlmacen: const [
        InventoryStockEntity(
          idAlmacenSucursal: 'store-001',
          nombreAlmacenSucursal: 'Mall del sur',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 34,
          cantidadStockMinimoAlerta: 34,
        ),
        InventoryStockEntity(
          idAlmacenSucursal: 'store-002',
          nombreAlmacenSucursal: 'Plaza norte',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 12,
          cantidadStockMinimoAlerta: 12,
        ),
        InventoryStockEntity(
          idAlmacenSucursal: 'store-003',
          nombreAlmacenSucursal: 'Jockey plaza',
          montoCostoUnitario: 0.95,
          montoPrecioVenta: 15.50,
          cantidadStockActual: 132,
          cantidadStockMinimoAlerta: 132,
        ),
      ],
    ),
  ];

  @override
  Future<InventoryCatalogSnapshotEntity> loadCatalog({
    String? categoryId,
    String query = '',
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final normalizedQuery = query.trim().toLowerCase();
    final filteredProducts = _products.where((product) {
      final matchesCategory =
          categoryId == null || product.idCategoriaProducto == categoryId;
      final matchesQuery = normalizedQuery.isEmpty ||
          product.nombreComercialProducto.toLowerCase().contains(normalizedQuery) ||
          product.codigoSkuProducto.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();

    return InventoryCatalogSnapshotEntity(
      categories: List.unmodifiable(_categories),
      products: List.unmodifiable(filteredProducts),
      stores: List.unmodifiable(_stores),
    );
  }

  @override
  Future<List<InventoryCategoryEntity>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_categories);
  }

  @override
  Future<List<InventoryProductEntity>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_products);
  }

  @override
  Future<InventoryCategoryEntity> saveCategory(
    InventoryCategoryEntity category,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final index = _categories.indexWhere(
      (item) => item.idCategoriaProducto == category.idCategoriaProducto,
    );

    if (index >= 0) {
      _categories[index] = category;
      return category;
    }

    _categories.add(category);
    return category;
  }

  @override
  Future<InventoryProductEntity> saveProduct(
    InventoryProductEntity product,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final index = _products.indexWhere(
      (item) => item.idProductoBase == product.idProductoBase,
    );
    if (index >= 0) {
      _products[index] = product;
      return product;
    }

    _products.add(product);
    return product;
  }

  @override
  Future<void> toggleCategoryStatus(String idCategoriaProducto) async {
    await Future.delayed(const Duration(milliseconds: 220));
    final index = _categories.indexWhere(
      (item) => item.idCategoriaProducto == idCategoriaProducto,
    );
    if (index == -1) return;
    _categories[index] = _categories[index].copyWith(
      estadoCategoriaActiva: !_categories[index].estadoCategoriaActiva,
    );
  }

  @override
  Future<void> toggleProductStatus(String idProductoBase) async {
    await Future.delayed(const Duration(milliseconds: 220));
    final index = _products.indexWhere((item) => item.idProductoBase == idProductoBase);
    if (index == -1) return;
    _products[index] = _products[index].copyWith(
      estadoProductoActivo: !_products[index].estadoProductoActivo,
    );
  }
}
