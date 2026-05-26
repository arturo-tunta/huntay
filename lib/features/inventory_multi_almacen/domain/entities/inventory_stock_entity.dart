import 'package:equatable/equatable.dart';

class InventoryStockEntity extends Equatable {
  const InventoryStockEntity({
    required this.idAlmacenSucursal,
    required this.nombreAlmacenSucursal,
    required this.montoCostoUnitario,
    required this.montoPrecioVenta,
    required this.cantidadStockActual,
    required this.cantidadStockMinimoAlerta,
  });

  final String idAlmacenSucursal;
  final String nombreAlmacenSucursal;
  final double montoCostoUnitario;
  final double montoPrecioVenta;
  final int cantidadStockActual;
  final int cantidadStockMinimoAlerta;

  @override
  List<Object?> get props => [
        idAlmacenSucursal,
        nombreAlmacenSucursal,
        montoCostoUnitario,
        montoPrecioVenta,
        cantidadStockActual,
        cantidadStockMinimoAlerta,
      ];
}

