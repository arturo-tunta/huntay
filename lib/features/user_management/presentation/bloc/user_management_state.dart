import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/user_entity.dart';

abstract class UserManagementState extends Equatable {
  const UserManagementState();
  @override
  List<Object?> get props => [];
}

class UserManagementInitial extends UserManagementState {
  const UserManagementInitial();
}

class UserManagementLoading extends UserManagementState {
  const UserManagementLoading();
}

class UserManagementLoaded extends UserManagementState {
  const UserManagementLoaded({
    required this.allUsers,
    required this.filteredUsers,
    this.roleFilter,
    this.statusFilter,
  });

  final List<UserEntity> allUsers;
  final List<UserEntity> filteredUsers;
  final String? roleFilter;
  final bool? statusFilter;

  List<String> get availableRoles =>
      allUsers.expand((u) => u.roles).toSet().toList()..sort();

  UserManagementLoaded copyWith({
    List<UserEntity>? allUsers,
    List<UserEntity>? filteredUsers,
    String? roleFilter,
    bool? statusFilter,
    bool clearRoleFilter = false,
    bool clearStatusFilter = false,
  }) {
    return UserManagementLoaded(
      allUsers: allUsers ?? this.allUsers,
      filteredUsers: filteredUsers ?? this.filteredUsers,
      roleFilter: clearRoleFilter ? null : (roleFilter ?? this.roleFilter),
      statusFilter:
          clearStatusFilter ? null : (statusFilter ?? this.statusFilter),
    );
  }

  @override
  List<Object?> get props => [filteredUsers, roleFilter, statusFilter];
}

class UserManagementError extends UserManagementState {
  const UserManagementError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}

