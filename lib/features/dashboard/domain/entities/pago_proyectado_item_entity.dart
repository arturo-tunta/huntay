import 'package:equatable/equatable.dart';

class PagoProyectadoItemEntity extends Equatable {
  const PagoProyectadoItemEntity({
    required this.idPagoProyectado,
    required this.titulo,
    required this.periodo,
    required this.total,
    required this.pagado,
    required this.pendiente,
    required this.fechaCreacion,
  });

  final String idPagoProyectado;
  final String titulo;
  final String periodo;
  final double total;
  final double pagado;
  final double pendiente;
  final DateTime fechaCreacion;

  @override
  List<Object?> get props => [
        idPagoProyectado,
        titulo,
        periodo,
        total,
        pagado,
        pendiente,
        fechaCreacion,
      ];
}

