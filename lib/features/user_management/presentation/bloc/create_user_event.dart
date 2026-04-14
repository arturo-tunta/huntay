import 'package:equatable/equatable.dart';

import 'create_user_state.dart';

abstract class CreateUserEvent extends Equatable {
  const CreateUserEvent();

  @override
  List<Object?> get props => [];
}

class CreateUserUsernameChanged extends CreateUserEvent {
  const CreateUserUsernameChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class CreateUserPasswordChanged extends CreateUserEvent {
  const CreateUserPasswordChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class CreateUserFullNameChanged extends CreateUserEvent {
  const CreateUserFullNameChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class CreateUserEmailChanged extends CreateUserEvent {
  const CreateUserEmailChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class CreateUserBirthDateChanged extends CreateUserEvent {
  const CreateUserBirthDateChanged(this.value);

  final DateTime value;

  @override
  List<Object?> get props => [value];
}

class CreateUserJoinDateChanged extends CreateUserEvent {
  const CreateUserJoinDateChanged(this.value);

  final DateTime value;

  @override
  List<Object?> get props => [value];
}

class CreateUserDocumentChanged extends CreateUserEvent {
  const CreateUserDocumentChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class CreateUserStatusChanged extends CreateUserEvent {
  const CreateUserStatusChanged(this.value);

  final bool value;

  @override
  List<Object?> get props => [value];
}

class CreateUserTabChanged extends CreateUserEvent {
  const CreateUserTabChanged(this.tab);

  final CreateUserTab tab;

  @override
  List<Object?> get props => [tab];
}

class CreateUserPermissionParentToggled extends CreateUserEvent {
  const CreateUserPermissionParentToggled({
    required this.permissionId,
    required this.value,
  });

  final String permissionId;
  final bool value;

  @override
  List<Object?> get props => [permissionId, value];
}

class CreateUserPermissionChildToggled extends CreateUserEvent {
  const CreateUserPermissionChildToggled({
    required this.permissionId,
    required this.value,
  });

  final String permissionId;
  final bool value;

  @override
  List<Object?> get props => [permissionId, value];
}

class CreateUserStoreSelected extends CreateUserEvent {
  const CreateUserStoreSelected(this.storeId);

  final String? storeId;

  @override
  List<Object?> get props => [storeId];
}

class CreateUserStoreAssigned extends CreateUserEvent {
  const CreateUserStoreAssigned();
}

class CreateUserStoreAssignmentToggled extends CreateUserEvent {
  const CreateUserStoreAssignmentToggled({
    required this.storeId,
    required this.value,
  });

  final String storeId;
  final bool value;

  @override
  List<Object?> get props => [storeId, value];
}

class CreateUserPermissionsLoadRequested extends CreateUserEvent {
  const CreateUserPermissionsLoadRequested();
}

class CreateUserPermissionsSaveRequested extends CreateUserEvent {
  const CreateUserPermissionsSaveRequested();
}

class CreateUserSubmitted extends CreateUserEvent {
  const CreateUserSubmitted();
}

class CreateUserFeedbackCleared extends CreateUserEvent {
  const CreateUserFeedbackCleared();
}

