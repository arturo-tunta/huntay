import '../../../auth/domain/entities/user_entity.dart';
import '../../domain/repositories/user_management_repository.dart';

/// Mock que simula SEG_Usuarios + SEG_Roles + SEG_Usuario_Roles.
/// Los 12 usuarios replican exactamente el diseño de la pantalla.
class UserManagementRepositoryImpl implements UserManagementRepository {
  // Lista mutable para simular persistencia en sesión
  static final List<UserEntity> _mockUsers = [
    UserEntity(
      idUsuario: 'mgmt-001',
      usernameAcceso: 'alberto.morales',
      nombresCompletos: 'Alberto Moraleisss',
      emailContacto: 'amorales@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Administrador'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-002',
      usernameAcceso: 'camilo.padilla',
      nombresCompletos: 'Camilo Padilla',
      emailContacto: 'cpadilla@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-003',
      usernameAcceso: 'elias.rodriguez',
      nombresCompletos: 'Elias Rodriguez',
      emailContacto: 'erodriguez@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-004',
      usernameAcceso: 'juan.rodriguez',
      nombresCompletos: 'Juan Rodriguez',
      emailContacto: 'jrodriguez@huntay.com',
      estadoUsuarioActivo: false, // ← inactivo (nombre en rojo)
      roles: ['Vendedor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-005',
      usernameAcceso: 'alberto.morales2',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales2@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Gerente'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-006',
      usernameAcceso: 'alberto.morales3',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales3@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Administrador'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-007',
      usernameAcceso: 'alberto.morales4',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales4@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-008',
      usernameAcceso: 'alberto.morales5',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales5@huntay.com',
      estadoUsuarioActivo: false, // ← inactivo (mostrará Reactivar)
      roles: ['Vendedor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-009',
      usernameAcceso: 'alberto.morales6',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales6@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-010',
      usernameAcceso: 'alberto.morales7',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales7@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Administrador'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-011',
      usernameAcceso: 'marco.estrada',
      nombresCompletos: 'Marco Estrada',
      emailContacto: 'mestrada@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Consultor'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
    UserEntity(
      idUsuario: 'mgmt-012',
      usernameAcceso: 'alberto.morales8',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales8@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Contador'],
      token: '',
      fechaIngresoEmpresa: DateTime(2026, 3, 22),
    ),
  ];

  static final Map<String, Set<String>> _userPermissions = {
    'mgmt-001': {
      'dashboard',
      'gestion_usuario',
      'reporte_ventas',
      'ventas',
      'datos_cliente',
      'forma_pago',
      'tipo_doc',
    },
    'mgmt-002': {
      'dashboard',
      'solicitud_cotizacion',
      'ventas',
      'datos_cliente',
      'tipo_doc',
    },
  };

  static final Map<String, Set<String>> _itemPermissions = {
    'item-001': {'dashboard', 'reporte_ventas'},
  };

  @override
  Future<List<UserEntity>> getUsers() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.unmodifiable(_mockUsers);
  }

  @override
  Future<UserEntity> createUser({
    required String usernameAcceso,
    required String password,
    required String nombresCompletos,
    required String emailContacto,
    required DateTime fechaNacimiento,
    required DateTime fechaIngresoEmpresa,
    required String numeroDocumentoIdentidad,
    required bool estadoUsuarioActivo,
    required List<String> roles,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (password.trim().isEmpty) {
      throw Exception('La contrasena es obligatoria.');
    }

    final normalizedUsername = usernameAcceso.trim().toLowerCase();
    final normalizedEmail = emailContacto.trim().toLowerCase();

    final usernameExists = _mockUsers.any(
      (u) => u.usernameAcceso.trim().toLowerCase() == normalizedUsername,
    );
    if (usernameExists) {
      throw Exception('El usuario ya existe. Usa otro nombre de acceso.');
    }

    final emailExists = _mockUsers.any(
      (u) => u.emailContacto.trim().toLowerCase() == normalizedEmail,
    );
    if (emailExists) {
      throw Exception('El correo ya esta registrado por otro usuario.');
    }

    final nextId = _buildNextUserId();
    final created = UserEntity(
      idUsuario: nextId,
      usernameAcceso: usernameAcceso.trim(),
      nombresCompletos: nombresCompletos.trim(),
      emailContacto: emailContacto.trim(),
      estadoUsuarioActivo: estadoUsuarioActivo,
      roles: roles.isEmpty ? const ['Vendedor'] : roles,
      token: '',
      numeroDocumentoIdentidad: numeroDocumentoIdentidad.trim(),
      fechaNacimiento: fechaNacimiento,
      fechaIngresoEmpresa: fechaIngresoEmpresa,
    );

    _mockUsers.add(created);
    return created;
  }

  @override
  Future<UserEntity> toggleUserStatus(String idUsuario) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final index = _mockUsers.indexWhere((u) => u.idUsuario == idUsuario);
    if (index == -1) throw Exception('Usuario no encontrado');

    final current = _mockUsers[index];
    final updated = UserEntity(
      idUsuario: current.idUsuario,
      usernameAcceso: current.usernameAcceso,
      nombresCompletos: current.nombresCompletos,
      emailContacto: current.emailContacto,
      estadoUsuarioActivo: !current.estadoUsuarioActivo,
      roles: current.roles,
      token: current.token,
      numeroDocumentoIdentidad: current.numeroDocumentoIdentidad,
      fechaNacimiento: current.fechaNacimiento,
      fechaIngresoEmpresa: current.fechaIngresoEmpresa,
    );

    _mockUsers[index] = updated;
    return updated;
  }

  @override
  Future<Set<String>> getAssignedPermissions({
    String? idUsuario,
    String? idItem,
  }) async {
    await Future.delayed(const Duration(milliseconds: 250));

    if (idUsuario == null && idItem == null) {
      throw Exception('Debes enviar un usuario o item para consultar permisos.');
    }

    if (idUsuario != null) {
      return Set<String>.from(_userPermissions[idUsuario] ?? <String>{});
    }

    return Set<String>.from(_itemPermissions[idItem] ?? <String>{});
  }

  @override
  Future<void> saveAssignedPermissions({
    required Set<String> permissionIds,
    String? idUsuario,
    String? idItem,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (idUsuario == null && idItem == null) {
      throw Exception('Debes enviar un usuario o item para guardar permisos.');
    }

    if (idUsuario != null) {
      _userPermissions[idUsuario] = Set<String>.from(permissionIds);
      return;
    }

    _itemPermissions[idItem!] = Set<String>.from(permissionIds);
  }

  String _buildNextUserId() {
    final maxNumericId = _mockUsers.fold<int>(0, (currentMax, user) {
      final match = RegExp(r'^mgmt-(\d+)$').firstMatch(user.idUsuario);
      if (match == null) return currentMax;
      final parsed = int.tryParse(match.group(1) ?? '0') ?? 0;
      return parsed > currentMax ? parsed : currentMax;
    });
    final next = (maxNumericId + 1).toString().padLeft(3, '0');
    return 'mgmt-$next';
  }
}

