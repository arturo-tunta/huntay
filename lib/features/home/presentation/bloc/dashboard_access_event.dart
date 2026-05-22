import 'package:equatable/equatable.dart';

abstract class DashboardAccessEvent extends Equatable {
  const DashboardAccessEvent();

  @override
  List<Object?> get props => [];
}

/// Solicita verificar si el usuario tiene acceso al dashboard.
class CheckDashboardAccessRequested extends DashboardAccessEvent {
  const CheckDashboardAccessRequested({
    required this.idUsuario,
  });

  final String idUsuario;

  @override
  List<Object?> get props => [idUsuario];
}

