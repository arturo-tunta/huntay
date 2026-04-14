import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/entities/user_entity.dart';
import '../../domain/usecases/get_users_usecase.dart';
import '../../domain/usecases/toggle_user_status_usecase.dart';
import 'user_management_event.dart';
import 'user_management_state.dart';

class UserManagementBloc
    extends Bloc<UserManagementEvent, UserManagementState> {
  UserManagementBloc({
    required GetUsersUsecase getUsers,
    required ToggleUserStatusUsecase toggleUserStatus,
  })  : _getUsers = getUsers,
        _toggleUserStatus = toggleUserStatus,
        super(const UserManagementInitial()) {
    on<UserManagementLoadRequested>(_onLoadRequested);
    on<UserManagementRoleFilterChanged>(_onRoleFilterChanged);
    on<UserManagementStatusFilterChanged>(_onStatusFilterChanged);
    on<UserManagementStatusToggled>(_onStatusToggled);
  }

  final GetUsersUsecase _getUsers;
  final ToggleUserStatusUsecase _toggleUserStatus;

  // ── Helpers de filtrado ──────────────────────────────────────────────────

  List<UserEntity> _applyFilters(
    List<UserEntity> all,
    String? roleFilter,
    bool? statusFilter,
  ) {
    return all.where((u) {
      final roleMatch = roleFilter == null || u.roles.contains(roleFilter);
      final statusMatch =
          statusFilter == null || u.estadoUsuarioActivo == statusFilter;
      return roleMatch && statusMatch;
    }).toList();
  }

  // ── Handlers ─────────────────────────────────────────────────────────────

  Future<void> _onLoadRequested(
    UserManagementLoadRequested event,
    Emitter<UserManagementState> emit,
  ) async {
    emit(const UserManagementLoading());
    try {
      final users = await _getUsers();
      emit(UserManagementLoaded(allUsers: users, filteredUsers: users));
    } catch (e) {
      emit(UserManagementError(e.toString()));
    }
  }

  Future<void> _onRoleFilterChanged(
    UserManagementRoleFilterChanged event,
    Emitter<UserManagementState> emit,
  ) async {
    final current = state;
    if (current is! UserManagementLoaded) return;

    final filtered = _applyFilters(
      current.allUsers,
      event.role,
      current.statusFilter,
    );
    emit(current.copyWith(
      filteredUsers: filtered,
      roleFilter: event.role,
      clearRoleFilter: event.role == null,
    ));
  }

  Future<void> _onStatusFilterChanged(
    UserManagementStatusFilterChanged event,
    Emitter<UserManagementState> emit,
  ) async {
    final current = state;
    if (current is! UserManagementLoaded) return;

    final filtered = _applyFilters(
      current.allUsers,
      current.roleFilter,
      event.isActive,
    );
    emit(current.copyWith(
      filteredUsers: filtered,
      statusFilter: event.isActive,
      clearStatusFilter: event.isActive == null,
    ));
  }

  Future<void> _onStatusToggled(
    UserManagementStatusToggled event,
    Emitter<UserManagementState> emit,
  ) async {
    final current = state;
    if (current is! UserManagementLoaded) return;

    try {
      final updated = await _toggleUserStatus(event.idUsuario);

      // Actualizar la lista completa
      final newAll = current.allUsers
          .map((u) => u.idUsuario == updated.idUsuario ? updated : u)
          .toList();

      final filtered = _applyFilters(
        newAll,
        current.roleFilter,
        current.statusFilter,
      );

      emit(current.copyWith(allUsers: newAll, filteredUsers: filtered));
    } catch (e) {
      emit(UserManagementError(e.toString()));
    }
  }
}

