import 'package:equatable/equatable.dart';

import 'pago_proyectado_linea_entity.dart';

class PagoProyectadoDetalleEntity extends Equatable {
  const PagoProyectadoDetalleEntity({
    required this.idPagoProyectado,
    required this.titulo,
    required this.periodo,
    required this.fechaCreacion,
    required this.pagado,
    required this.pendiente,
    required this.lineas,
  });

  final String idPagoProyectado;
  final String titulo;
  final String periodo;
  final DateTime fechaCreacion;
  final double pagado;
  final double pendiente;
  final List<PagoProyectadoLineaEntity> lineas;

  double get totalProyectado =>
      lineas.fold<double>(0, (sum, item) => sum + item.monto);

  PagoProyectadoDetalleEntity copyWith({
    String? idPagoProyectado,
    String? titulo,
    String? periodo,
    DateTime? fechaCreacion,
    double? pagado,
    double? pendiente,
    List<PagoProyectadoLineaEntity>? lineas,
  }) {
    return PagoProyectadoDetalleEntity(
      idPagoProyectado: idPagoProyectado ?? this.idPagoProyectado,
      titulo: titulo ?? this.titulo,
      periodo: periodo ?? this.periodo,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      pagado: pagado ?? this.pagado,
      pendiente: pendiente ?? this.pendiente,
      lineas: lineas ?? this.lineas,
    );
  }

  @override
  List<Object?> get props => [
        idPagoProyectado,
        titulo,
        periodo,
        fechaCreacion,
        pagado,
        pendiente,
        lineas,
      ];
}

