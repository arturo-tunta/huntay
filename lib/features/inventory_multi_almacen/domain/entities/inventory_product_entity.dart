import 'inventory_stock_entity.dart';
import 'package:equatable/equatable.dart';

class InventoryProductEntity extends Equatable {
  const InventoryProductEntity({
    required this.idProductoBase,
    required this.codigoSkuProducto,
    required this.idCategoriaProducto,
    required this.tipoItemProductoOServicio,
    required this.nombreComercialProducto,
    required this.tipoImpuestoIgv,
    required this.unidadMedidaVenta,
    required this.urlFotoProducto,
    required this.estadoProductoActivo,
    required this.stockPorAlmacen,
  });

  final String idProductoBase;
  final String codigoSkuProducto;
  final String idCategoriaProducto;
  final String tipoItemProductoOServicio;
  final String nombreComercialProducto;
  final String tipoImpuestoIgv;
  final String unidadMedidaVenta;
  final String urlFotoProducto;
  final bool estadoProductoActivo;
  final List<InventoryStockEntity> stockPorAlmacen;

  InventoryProductEntity copyWith({
    String? codigoSkuProducto,
    String? idCategoriaProducto,
    String? tipoItemProductoOServicio,
    String? nombreComercialProducto,
    String? tipoImpuestoIgv,
    String? unidadMedidaVenta,
    String? urlFotoProducto,
    bool? estadoProductoActivo,
    List<InventoryStockEntity>? stockPorAlmacen,
  }) {
    return InventoryProductEntity(
      idProductoBase: idProductoBase,
      codigoSkuProducto: codigoSkuProducto ?? this.codigoSkuProducto,
      idCategoriaProducto: idCategoriaProducto ?? this.idCategoriaProducto,
      tipoItemProductoOServicio:
          tipoItemProductoOServicio ?? this.tipoItemProductoOServicio,
      nombreComercialProducto:
          nombreComercialProducto ?? this.nombreComercialProducto,
      tipoImpuestoIgv: tipoImpuestoIgv ?? this.tipoImpuestoIgv,
      unidadMedidaVenta: unidadMedidaVenta ?? this.unidadMedidaVenta,
      urlFotoProducto: urlFotoProducto ?? this.urlFotoProducto,
      estadoProductoActivo:
          estadoProductoActivo ?? this.estadoProductoActivo,
      stockPorAlmacen: stockPorAlmacen ?? this.stockPorAlmacen,
    );
  }

  @override
  List<Object?> get props => [
        idProductoBase,
        codigoSkuProducto,
        idCategoriaProducto,
        tipoItemProductoOServicio,
        nombreComercialProducto,
        tipoImpuestoIgv,
        unidadMedidaVenta,
        urlFotoProducto,
        estadoProductoActivo,
        stockPorAlmacen,
      ];
}

