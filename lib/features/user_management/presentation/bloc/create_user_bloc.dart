import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/mocks/create_user_permissions_mock.dart';
import '../../domain/entities/user_store_assignment.dart';
import '../../domain/usecases/get_assigned_permissions_usecase.dart';
import '../../domain/usecases/create_user_usecase.dart';
import 'create_user_event.dart';
import 'create_user_state.dart';

class CreateUserBloc extends Bloc<CreateUserEvent, CreateUserState> {
  CreateUserBloc({
    required CreateUserUsecase createUser,
    GetAssignedPermissionsUsecase? permissionsUsecase,
    String? permissionsUserId,
    String? permissionsItemId,
    CreateUserTab initialTab = CreateUserTab.security,
  })
      : _createUser = createUser,
        _permissionsUsecase = permissionsUsecase,
        _permissionsUserId = permissionsUserId,
        _permissionsItemId = permissionsItemId,
        super(
          CreateUserState(
            activeTab: initialTab,
            permissionTree: kCreateUserPermissionTree,
            selectedPermissionIds: kCreateUserDefaultSelectedPermissions,
            availableStores: kCreateUserStoreOptions,
          ),
        ) {
    on<CreateUserUsernameChanged>(_onUsernameChanged);
    on<CreateUserPasswordChanged>(_onPasswordChanged);
    on<CreateUserFullNameChanged>(_onFullNameChanged);
    on<CreateUserEmailChanged>(_onEmailChanged);
    on<CreateUserBirthDateChanged>(_onBirthDateChanged);
    on<CreateUserJoinDateChanged>(_onJoinDateChanged);
    on<CreateUserDocumentChanged>(_onDocumentChanged);
    on<CreateUserStatusChanged>(_onStatusChanged);
    on<CreateUserTabChanged>(_onTabChanged);
    on<CreateUserPermissionParentToggled>(_onParentPermissionToggled);
    on<CreateUserPermissionChildToggled>(_onChildPermissionToggled);
    on<CreateUserStoreSelected>(_onStoreSelected);
    on<CreateUserStoreAssigned>(_onStoreAssigned);
    on<CreateUserStoreAssignmentToggled>(_onStoreAssignmentToggled);
    on<CreateUserPermissionsLoadRequested>(_onPermissionsLoadRequested);
    on<CreateUserPermissionsSaveRequested>(_onPermissionsSaveRequested);
    on<CreateUserSubmitted>(_onSubmitted);
    on<CreateUserFeedbackCleared>(_onFeedbackCleared);

    // Carga inicial de asignaciones mock de INV_Usuario_Almacenes.
    add(const CreateUserStoreSelected(null));

    if (_permissionsUsecase != null &&
        (_permissionsUserId != null || _permissionsItemId != null)) {
      add(const CreateUserPermissionsLoadRequested());
    }
  }

  final CreateUserUsecase _createUser;
  final GetAssignedPermissionsUsecase? _permissionsUsecase;
  final String? _permissionsUserId;
  final String? _permissionsItemId;

  void _onUsernameChanged(
    CreateUserUsernameChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      username: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearUsernameError: true,
    ));
  }

  void _onPasswordChanged(
    CreateUserPasswordChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      password: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearPasswordError: true,
    ));
  }

  void _onFullNameChanged(
    CreateUserFullNameChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      fullName: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearFullNameError: true,
    ));
  }

  void _onEmailChanged(
    CreateUserEmailChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      email: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearEmailError: true,
    ));
  }

  void _onBirthDateChanged(
    CreateUserBirthDateChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      birthDate: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearBirthDateError: true,
    ));
  }

  void _onJoinDateChanged(
    CreateUserJoinDateChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      joinDate: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearJoinDateError: true,
    ));
  }

  void _onDocumentChanged(
    CreateUserDocumentChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      documentId: event.value,
      isSuccess: false,
      clearErrorMessage: true,
      clearDocumentIdError: true,
    ));
  }

  void _onStatusChanged(
    CreateUserStatusChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      isActive: event.value,
      isSuccess: false,
      clearErrorMessage: true,
    ));
  }

  void _onTabChanged(
    CreateUserTabChanged event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(activeTab: event.tab));
  }

  void _onParentPermissionToggled(
    CreateUserPermissionParentToggled event,
    Emitter<CreateUserState> emit,
  ) {
    final selected = Set<String>.from(state.selectedPermissionIds);
    if (event.value) {
      selected.add(event.permissionId);
    } else {
      selected.remove(event.permissionId);
    }
    emit(state.copyWith(
      selectedPermissionIds: selected,
      clearErrorMessage: true,
      permissionsSaved: false,
      isSuccess: false,
    ));
  }

  void _onChildPermissionToggled(
    CreateUserPermissionChildToggled event,
    Emitter<CreateUserState> emit,
  ) {
    final selected = Set<String>.from(state.selectedPermissionIds);
    if (event.value) {
      selected.add(event.permissionId);
    } else {
      selected.remove(event.permissionId);
    }
    emit(state.copyWith(
      selectedPermissionIds: selected,
      clearErrorMessage: true,
      permissionsSaved: false,
      isSuccess: false,
    ));
  }

  void _onStoreSelected(
    CreateUserStoreSelected event,
    Emitter<CreateUserState> emit,
  ) {
    final shouldInitDefaults =
        state.assignedStores.isEmpty && event.storeId == null;
    emit(state.copyWith(
      selectedStoreId: event.storeId,
      assignedStores: shouldInitDefaults
          ? List<UserStoreAssignment>.from(kCreateUserDefaultAssignedStores)
          : state.assignedStores,
      clearErrorMessage: true,
      isSuccess: false,
    ));
  }

  void _onStoreAssigned(
    CreateUserStoreAssigned event,
    Emitter<CreateUserState> emit,
  ) {
    final selectedStoreId = state.selectedStoreId;
    if (selectedStoreId == null) {
      emit(state.copyWith(
        errorMessage: 'Selecciona una tienda para asignar.',
      ));
      return;
    }

    final alreadyAssigned = state.assignedStores.any(
      (item) => item.idAlmacenSucursal == selectedStoreId,
    );
    if (alreadyAssigned) {
      emit(state.copyWith(
        errorMessage: 'La tienda ya esta asignada a este usuario.',
      ));
      return;
    }

    final selectedStore = state.availableStores.firstWhere(
      (store) => store.idAlmacenSucursal == selectedStoreId,
    );

    final updated = List<UserStoreAssignment>.from(state.assignedStores)
      ..add(
        UserStoreAssignment(
          idAlmacenSucursal: selectedStore.idAlmacenSucursal,
          nombreAlmacenSucursal: selectedStore.nombreAlmacenSucursal,
          fechaAsignacion: DateTime.now(),
          estadoAsignacionActiva: true,
        ),
      );

    emit(state.copyWith(
      assignedStores: updated,
      clearSelectedStore: true,
      clearErrorMessage: true,
      isSuccess: false,
    ));
  }

  void _onStoreAssignmentToggled(
    CreateUserStoreAssignmentToggled event,
    Emitter<CreateUserState> emit,
  ) {
    final updated = state.assignedStores
        .map((item) => item.idAlmacenSucursal == event.storeId
            ? item.copyWith(estadoAsignacionActiva: event.value)
            : item)
        .toList();
    emit(state.copyWith(
      assignedStores: updated,
      clearErrorMessage: true,
      isSuccess: false,
    ));
  }

  Future<void> _onPermissionsLoadRequested(
    CreateUserPermissionsLoadRequested event,
    Emitter<CreateUserState> emit,
  ) async {
    if (_permissionsUsecase == null) return;

    emit(state.copyWith(
      isLoadingPermissions: true,
      permissionsSaved: false,
      clearErrorMessage: true,
    ));

    try {
      final assigned = await _permissionsUsecase!.loadAssignedPermissions(
        idUsuario: _permissionsUserId,
        idItem: _permissionsItemId,
      );
      emit(state.copyWith(
        isLoadingPermissions: false,
        selectedPermissionIds: assigned,
        permissionsSaved: false,
        clearErrorMessage: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoadingPermissions: false,
        permissionsSaved: false,
        errorMessage: _toMessage(e),
      ));
    }
  }

  Future<void> _onPermissionsSaveRequested(
    CreateUserPermissionsSaveRequested event,
    Emitter<CreateUserState> emit,
  ) async {
    if (_permissionsUsecase == null ||
        (_permissionsUserId == null && _permissionsItemId == null)) {
      emit(state.copyWith(
        errorMessage: 'No se encontro el objetivo para guardar permisos.',
      ));
      return;
    }

    emit(state.copyWith(
      isSubmitting: true,
      permissionsSaved: false,
      clearErrorMessage: true,
    ));

    try {
      await _permissionsUsecase!.saveAssignedPermissions(
        permissionIds: state.selectedPermissionIds,
        idUsuario: _permissionsUserId,
        idItem: _permissionsItemId,
      );
      emit(state.copyWith(
        isSubmitting: false,
        permissionsSaved: true,
        clearErrorMessage: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isSubmitting: false,
        permissionsSaved: false,
        errorMessage: _toMessage(e),
      ));
    }
  }

  Future<void> _onSubmitted(
    CreateUserSubmitted event,
    Emitter<CreateUserState> emit,
  ) async {
    final validation = _validate(state);
    if (validation.hasErrors) {
      emit(state.copyWith(
        activeTab:
            validation.permissionsError != null ? CreateUserTab.permissions : state.activeTab,
        usernameError: validation.usernameError,
        passwordError: validation.passwordError,
        fullNameError: validation.fullNameError,
        emailError: validation.emailError,
        birthDateError: validation.birthDateError,
        joinDateError: validation.joinDateError,
        documentIdError: validation.documentIdError,
        errorMessage: validation.permissionsError,
        isSuccess: false,
      ));
      return;
    }

    emit(state.copyWith(
      isSubmitting: true,
      isSuccess: false,
      clearErrorMessage: true,
    ));

    try {
      await _createUser(
        usernameAcceso: state.username.trim(),
        password: state.password,
        nombresCompletos: state.fullName.trim(),
        emailContacto: state.email.trim(),
        fechaNacimiento: state.birthDate!,
        fechaIngresoEmpresa: state.joinDate!,
        numeroDocumentoIdentidad: state.documentId.trim(),
        estadoUsuarioActivo: state.isActive,
      );

      emit(state.copyWith(
        isSubmitting: false,
        isSuccess: true,
        clearErrorMessage: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isSubmitting: false,
        isSuccess: false,
        errorMessage: _toMessage(e),
      ));
    }
  }

  void _onFeedbackCleared(
    CreateUserFeedbackCleared event,
    Emitter<CreateUserState> emit,
  ) {
    emit(state.copyWith(
      isSuccess: false,
      permissionsSaved: false,
      clearErrorMessage: true,
    ));
  }

  _ValidationResult _validate(CreateUserState current) {
    final username = current.username.trim();
    final password = current.password;
    final fullName = current.fullName.trim();
    final email = current.email.trim();
    final documentId = current.documentId.trim();

    String? usernameError;
    String? passwordError;
    String? fullNameError;
    String? emailError;
    String? birthDateError;
    String? joinDateError;
    String? documentIdError;
    String? permissionsError;

    if (username.isEmpty) {
      usernameError = 'Usuario requerido';
    }

    if (password.trim().isEmpty) {
      passwordError = 'Contrasena requerida';
    } else if (password.length < 6) {
      passwordError = 'Minimo 6 caracteres';
    }

    if (fullName.isEmpty) {
      fullNameError = 'Nombres y apellidos requeridos';
    }

    if (email.isEmpty) {
      emailError = 'Correo requerido';
    } else if (!_isValidEmail(email)) {
      emailError = 'Correo invalido';
    }

    if (current.birthDate == null) {
      birthDateError = 'Fecha requerida';
    }

    if (current.joinDate == null) {
      joinDateError = 'Fecha requerida';
    }

    if (documentId.isEmpty) {
      documentIdError = 'Documento requerido';
    }

    if (current.selectedPermissionIds.isEmpty) {
      permissionsError = 'Selecciona al menos un permiso.';
    }

    return _ValidationResult(
      usernameError: usernameError,
      passwordError: passwordError,
      fullNameError: fullNameError,
      emailError: emailError,
      birthDateError: birthDateError,
      joinDateError: joinDateError,
      documentIdError: documentIdError,
      permissionsError: permissionsError,
    );
  }

  bool _isValidEmail(String email) {
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return regex.hasMatch(email);
  }

  String _toMessage(Object error) {
    final raw = error.toString();
    if (raw.startsWith('Exception: ')) {
      return raw.replaceFirst('Exception: ', '');
    }
    return raw;
  }
}

class _ValidationResult {
  const _ValidationResult({
    this.usernameError,
    this.passwordError,
    this.fullNameError,
    this.emailError,
    this.birthDateError,
    this.joinDateError,
    this.documentIdError,
    this.permissionsError,
  });

  final String? usernameError;
  final String? passwordError;
  final String? fullNameError;
  final String? emailError;
  final String? birthDateError;
  final String? joinDateError;
  final String? documentIdError;
  final String? permissionsError;

  bool get hasErrors =>
      usernameError != null ||
      passwordError != null ||
      fullNameError != null ||
      emailError != null ||
      birthDateError != null ||
      joinDateError != null ||
      documentIdError != null ||
      permissionsError != null;
}

