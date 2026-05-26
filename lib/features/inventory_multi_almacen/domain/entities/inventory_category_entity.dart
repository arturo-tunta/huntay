import 'package:equatable/equatable.dart';

class InventoryCategoryEntity extends Equatable {
  const InventoryCategoryEntity({
    required this.idCategoriaProducto,
    required this.codigoCategoria,
    required this.nombreCategoria,
    required this.descripcionCategoria,
    required this.idCuentaContableAsociada,
    required this.estadoCategoriaActiva,
  });

  final String idCategoriaProducto;
  final String codigoCategoria;
  final String nombreCategoria;
  final String descripcionCategoria;
  final String idCuentaContableAsociada;
  final bool estadoCategoriaActiva;

  InventoryCategoryEntity copyWith({
    String? codigoCategoria,
    String? nombreCategoria,
    String? descripcionCategoria,
    String? idCuentaContableAsociada,
    bool? estadoCategoriaActiva,
  }) {
    return InventoryCategoryEntity(
      idCategoriaProducto: idCategoriaProducto,
      codigoCategoria: codigoCategoria ?? this.codigoCategoria,
      nombreCategoria: nombreCategoria ?? this.nombreCategoria,
      descripcionCategoria: descripcionCategoria ?? this.descripcionCategoria,
      idCuentaContableAsociada:
          idCuentaContableAsociada ?? this.idCuentaContableAsociada,
      estadoCategoriaActiva:
          estadoCategoriaActiva ?? this.estadoCategoriaActiva,
    );
  }

  @override
  List<Object?> get props => [
        idCategoriaProducto,
        codigoCategoria,
        nombreCategoria,
        descripcionCategoria,
        idCuentaContableAsociada,
        estadoCategoriaActiva,
      ];
}

