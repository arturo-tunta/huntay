import 'package:equatable/equatable.dart';

/// Catalogo mock equivalente a INV_Almacenes_Sucursales.
class UserStoreOption extends Equatable {
  const UserStoreOption({
    required this.idAlmacenSucursal,
    required this.nombreAlmacenSucursal,
  });

  final String idAlmacenSucursal;
  final String nombreAlmacenSucursal;

  @override
  List<Object?> get props => [idAlmacenSucursal, nombreAlmacenSucursal];
}

