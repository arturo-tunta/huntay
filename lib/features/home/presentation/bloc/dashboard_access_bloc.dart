import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../user_management/domain/usecases/check_user_permission_usecase.dart';
import 'dashboard_access_event.dart';
import 'dashboard_access_state.dart';

/// BLoC que valida si un usuario tiene acceso al dashboard.
///
/// Verifica los permisos 'dashboard' y 'movimiento_diario' antes de permitir la navegación.
class DashboardAccessBloc
    extends Bloc<DashboardAccessEvent, DashboardAccessState> {
  DashboardAccessBloc({
    required CheckUserPermissionUsecase checkPermission,
  })  : _checkPermission = checkPermission,
        super(const DashboardAccessInitial()) {
    on<CheckDashboardAccessRequested>(_onCheckDashboardAccess);
  }

  final CheckUserPermissionUsecase _checkPermission;

  Future<void> _onCheckDashboardAccess(
    CheckDashboardAccessRequested event,
    Emitter<DashboardAccessState> emit,
  ) async {
    emit(const DashboardAccessLoading());

    try {
      final hasDashboardPermission = await _checkPermission(
        idUsuario: event.idUsuario,
        permissionId: 'dashboard',
      );
      final hasMovimientoPermission = await _checkPermission(
        idUsuario: event.idUsuario,
        permissionId: 'movimiento_diario',
      );

      if (hasDashboardPermission && hasMovimientoPermission) {
        emit(const DashboardAccessGranted());
      } else {
        emit(
          const DashboardAccessDenied(
            message:
                'No tienes permisos para acceder al dashboard y al módulo de movimientos.',
          ),
        );
      }
    } catch (e) {
      emit(
        DashboardAccessDenied(
          message: 'Error al verificar permisos: ${e.toString()}',
        ),
      );
    }
  }
}

