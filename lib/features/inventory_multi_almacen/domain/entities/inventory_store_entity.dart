import 'package:equatable/equatable.dart';

class InventoryStoreEntity extends Equatable {
  const InventoryStoreEntity({
    required this.idAlmacenSucursal,
    required this.nombreAlmacenSucursal,
    required this.estadoAlmacenActivo,
  });

  final String idAlmacenSucursal;
  final String nombreAlmacenSucursal;
  final bool estadoAlmacenActivo;

  @override
  List<Object?> get props => [idAlmacenSucursal, nombreAlmacenSucursal, estadoAlmacenActivo];
}

