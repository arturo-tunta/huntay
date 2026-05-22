import 'package:equatable/equatable.dart';

abstract class DashboardAccessState extends Equatable {
  const DashboardAccessState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial.
class DashboardAccessInitial extends DashboardAccessState {
  const DashboardAccessInitial();
}

/// Verificando acceso.
class DashboardAccessLoading extends DashboardAccessState {
  const DashboardAccessLoading();
}

/// Usuario tiene acceso al dashboard/movimiento_diario.
class DashboardAccessGranted extends DashboardAccessState {
  const DashboardAccessGranted();
}

/// Usuario NO tiene acceso al dashboard/movimiento_diario.
class DashboardAccessDenied extends DashboardAccessState {
  const DashboardAccessDenied({
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [message];
}

