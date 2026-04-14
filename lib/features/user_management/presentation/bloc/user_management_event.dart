import 'package:equatable/equatable.dart';

abstract class UserManagementEvent extends Equatable {
  const UserManagementEvent();
  @override
  List<Object?> get props => [];
}

class UserManagementLoadRequested extends UserManagementEvent {
  const UserManagementLoadRequested();
}

class UserManagementRoleFilterChanged extends UserManagementEvent {
  const UserManagementRoleFilterChanged(this.role);
  final String? role;
  @override
  List<Object?> get props => [role];
}

class UserManagementStatusFilterChanged extends UserManagementEvent {
  const UserManagementStatusFilterChanged(this.isActive);
  final bool? isActive;
  @override
  List<Object?> get props => [isActive];
}

class UserManagementStatusToggled extends UserManagementEvent {
  const UserManagementStatusToggled(this.idUsuario);
  final String idUsuario;
  @override
  List<Object?> get props => [idUsuario];
}

