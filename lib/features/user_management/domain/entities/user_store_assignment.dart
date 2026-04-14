import 'package:equatable/equatable.dart';

/// Mock de INV_Usuario_Almacenes para la pantalla Crear Usuario.
class UserStoreAssignment extends Equatable {
  const UserStoreAssignment({
    required this.idAlmacenSucursal,
    required this.nombreAlmacenSucursal,
    required this.fechaAsignacion,
    required this.estadoAsignacionActiva,
  });

  final String idAlmacenSucursal;
  final String nombreAlmacenSucursal;
  final DateTime fechaAsignacion;
  final bool estadoAsignacionActiva;

  UserStoreAssignment copyWith({
    bool? estadoAsignacionActiva,
  }) {
    return UserStoreAssignment(
      idAlmacenSucursal: idAlmacenSucursal,
      nombreAlmacenSucursal: nombreAlmacenSucursal,
      fechaAsignacion: fechaAsignacion,
      estadoAsignacionActiva:
          estadoAsignacionActiva ?? this.estadoAsignacionActiva,
    );
  }

  @override
  List<Object?> get props => [
        idAlmacenSucursal,
        nombreAlmacenSucursal,
        fechaAsignacion,
        estadoAsignacionActiva,
      ];
}

