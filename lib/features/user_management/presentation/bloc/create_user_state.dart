import 'package:equatable/equatable.dart';

import '../../domain/entities/user_permission_node.dart';
import '../../domain/entities/user_store_assignment.dart';
import '../../domain/entities/user_store_option.dart';

enum CreateUserTab { security, permissions, stores }

class CreateUserState extends Equatable {
  const CreateUserState({
    this.activeTab = CreateUserTab.security,
    this.permissionTree = const <UserPermissionNode>[],
    this.selectedPermissionIds = const <String>{},
    this.availableStores = const <UserStoreOption>[],
    this.assignedStores = const <UserStoreAssignment>[],
    this.selectedStoreId,
    this.isLoadingPermissions = false,
    this.permissionsSaved = false,
    this.username = '',
    this.password = '',
    this.fullName = '',
    this.email = '',
    this.birthDate,
    this.joinDate,
    this.documentId = '',
    this.isActive = true,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.errorMessage,
    this.usernameError,
    this.passwordError,
    this.fullNameError,
    this.emailError,
    this.birthDateError,
    this.joinDateError,
    this.documentIdError,
  });

  final CreateUserTab activeTab;
  final List<UserPermissionNode> permissionTree;
  final Set<String> selectedPermissionIds;
  final List<UserStoreOption> availableStores;
  final List<UserStoreAssignment> assignedStores;
  final String? selectedStoreId;
  final bool isLoadingPermissions;
  final bool permissionsSaved;

  String? get selectedStoreName {
    if (selectedStoreId == null) return null;
    final found = availableStores.where(
      (store) => store.idAlmacenSucursal == selectedStoreId,
    );
    if (found.isEmpty) return null;
    return found.first.nombreAlmacenSucursal;
  }

  final String username;
  final String password;
  final String fullName;
  final String email;
  final DateTime? birthDate;
  final DateTime? joinDate;
  final String documentId;
  final bool isActive;

  final bool isSubmitting;
  final bool isSuccess;
  final String? errorMessage;

  final String? usernameError;
  final String? passwordError;
  final String? fullNameError;
  final String? emailError;
  final String? birthDateError;
  final String? joinDateError;
  final String? documentIdError;

  CreateUserState copyWith({
    CreateUserTab? activeTab,
    List<UserPermissionNode>? permissionTree,
    Set<String>? selectedPermissionIds,
    List<UserStoreOption>? availableStores,
    List<UserStoreAssignment>? assignedStores,
    String? selectedStoreId,
    bool clearSelectedStore = false,
    bool? isLoadingPermissions,
    bool? permissionsSaved,
    String? username,
    String? password,
    String? fullName,
    String? email,
    DateTime? birthDate,
    bool clearBirthDate = false,
    DateTime? joinDate,
    bool clearJoinDate = false,
    String? documentId,
    bool? isActive,
    bool? isSubmitting,
    bool? isSuccess,
    String? errorMessage,
    bool clearErrorMessage = false,
    String? usernameError,
    bool clearUsernameError = false,
    String? passwordError,
    bool clearPasswordError = false,
    String? fullNameError,
    bool clearFullNameError = false,
    String? emailError,
    bool clearEmailError = false,
    String? birthDateError,
    bool clearBirthDateError = false,
    String? joinDateError,
    bool clearJoinDateError = false,
    String? documentIdError,
    bool clearDocumentIdError = false,
  }) {
    return CreateUserState(
      activeTab: activeTab ?? this.activeTab,
      permissionTree: permissionTree ?? this.permissionTree,
      selectedPermissionIds: selectedPermissionIds ?? this.selectedPermissionIds,
      availableStores: availableStores ?? this.availableStores,
      assignedStores: assignedStores ?? this.assignedStores,
      selectedStoreId:
          clearSelectedStore ? null : (selectedStoreId ?? this.selectedStoreId),
      isLoadingPermissions: isLoadingPermissions ?? this.isLoadingPermissions,
      permissionsSaved: permissionsSaved ?? this.permissionsSaved,
      username: username ?? this.username,
      password: password ?? this.password,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      birthDate: clearBirthDate ? null : (birthDate ?? this.birthDate),
      joinDate: clearJoinDate ? null : (joinDate ?? this.joinDate),
      documentId: documentId ?? this.documentId,
      isActive: isActive ?? this.isActive,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      usernameError:
          clearUsernameError ? null : (usernameError ?? this.usernameError),
      passwordError:
          clearPasswordError ? null : (passwordError ?? this.passwordError),
      fullNameError:
          clearFullNameError ? null : (fullNameError ?? this.fullNameError),
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      birthDateError: clearBirthDateError
          ? null
          : (birthDateError ?? this.birthDateError),
      joinDateError:
          clearJoinDateError ? null : (joinDateError ?? this.joinDateError),
      documentIdError: clearDocumentIdError
          ? null
          : (documentIdError ?? this.documentIdError),
    );
  }

  @override
  List<Object?> get props => [
        username,
        activeTab,
        permissionTree,
        selectedPermissionIds,
        availableStores,
        assignedStores,
        selectedStoreId,
        isLoadingPermissions,
        permissionsSaved,
        password,
        fullName,
        email,
        birthDate,
        joinDate,
        documentId,
        isActive,
        isSubmitting,
        isSuccess,
        errorMessage,
        usernameError,
        passwordError,
        fullNameError,
        emailError,
        birthDateError,
        joinDateError,
        documentIdError,
      ];
}

