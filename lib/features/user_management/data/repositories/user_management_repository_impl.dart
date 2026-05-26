import '../../../auth/domain/entities/user_entity.dart';
import '../../domain/repositories/user_management_repository.dart';

/// Mock que simula SEG_Usuarios + SEG_Roles + SEG_Usuario_Roles.
/// Los usuarios replican el mismo catálogo usado por `auth`.
class UserManagementRepositoryImpl implements UserManagementRepository {
  // Lista mutable para simular persistencia en sesión
  static final List<UserEntity> _mockUsers = [
    UserEntity(
      idUsuario: 'uuid-seg-001',
      usernameAcceso: 'admin',
      nombresCompletos: 'Administrador Principal',
      emailContacto: 'admin@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Administrador'],
      token: 'mock_jwt_admin_huntay_001',
      numeroDocumentoIdentidad: '12345678',
      fechaNacimiento: DateTime(1990, 5, 15),
      fechaIngresoEmpresa: DateTime(2020, 1, 10),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-002',
      usernameAcceso: 'cajero1',
      nombresCompletos: 'Juan Carlos Mamani',
      emailContacto: 'jmamani@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Cajero'],
      token: 'mock_jwt_cajero_huntay_002',
      numeroDocumentoIdentidad: '87654321',
      fechaNacimiento: DateTime(1995, 8, 22),
      fechaIngresoEmpresa: DateTime(2022, 3, 1),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-003',
      usernameAcceso: 'pedro.quispe',
      nombresCompletos: 'Pedro Quispe Flores',
      emailContacto: 'pquispe@huntay.com',
      estadoUsuarioActivo: false,
      roles: [],
      token: '',
      numeroDocumentoIdentidad: '11223344',
      fechaNacimiento: DateTime(1988, 12, 3),
      fechaIngresoEmpresa: DateTime(2019, 7, 15),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-004',
      usernameAcceso: 'vendedor1',
      nombresCompletos: 'Camila Salazar',
      emailContacto: 'csalazar@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: 'mock_jwt_vendedor_huntay_004',
      numeroDocumentoIdentidad: '44556677',
      fechaNacimiento: DateTime(1996, 11, 14),
      fechaIngresoEmpresa: DateTime(2021, 9, 13),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-005',
      usernameAcceso: 'gerente1',
      nombresCompletos: 'Alberto Morales',
      emailContacto: 'amorales@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Gerente'],
      token: 'mock_jwt_gerente_huntay_005',
      numeroDocumentoIdentidad: '55667788',
      fechaNacimiento: DateTime(1987, 4, 9),
      fechaIngresoEmpresa: DateTime(2018, 6, 20),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-006',
      usernameAcceso: 'admin2',
      nombresCompletos: 'Elena Torres',
      emailContacto: 'etorres@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Administrador'],
      token: 'mock_jwt_admin_huntay_006',
      numeroDocumentoIdentidad: '66778899',
      fechaNacimiento: DateTime(1991, 2, 18),
      fechaIngresoEmpresa: DateTime(2023, 1, 12),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-007',
      usernameAcceso: 'vendedor2',
      nombresCompletos: 'Elias Rodriguez',
      emailContacto: 'erodriguez@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: 'mock_jwt_vendedor_huntay_007',
      numeroDocumentoIdentidad: '77889900',
      fechaNacimiento: DateTime(1994, 7, 3),
      fechaIngresoEmpresa: DateTime(2022, 8, 8),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-008',
      usernameAcceso: 'vendedor3',
      nombresCompletos: 'Rosa Quispe',
      emailContacto: 'rquispe@huntay.com',
      estadoUsuarioActivo: false, // ← inactivo (mostrará Reactivar)
      roles: ['Vendedor'],
      token: '',
      numeroDocumentoIdentidad: '88990011',
      fechaNacimiento: DateTime(1993, 9, 27),
      fechaIngresoEmpresa: DateTime(2024, 2, 15),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-009',
      usernameAcceso: 'vendedor4',
      nombresCompletos: 'Daniel Rojas',
      emailContacto: 'drojas@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Vendedor'],
      token: 'mock_jwt_vendedor_huntay_009',
      numeroDocumentoIdentidad: '99001122',
      fechaNacimiento: DateTime(1997, 1, 30),
      fechaIngresoEmpresa: DateTime(2023, 10, 5),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-010',
      usernameAcceso: 'admin3',
      nombresCompletos: 'Sofia Mendoza',
      emailContacto: 'smendoza@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Administrador'],
      token: 'mock_jwt_admin_huntay_010',
      numeroDocumentoIdentidad: '10111213',
      fechaNacimiento: DateTime(1989, 10, 11),
      fechaIngresoEmpresa: DateTime(2021, 5, 17),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-011',
      usernameAcceso: 'consultor1',
      nombresCompletos: 'Marco Estrada',
      emailContacto: 'mestrada@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Consultor'],
      token: 'mock_jwt_consultor_huntay_011',
      numeroDocumentoIdentidad: '11121314',
      fechaNacimiento: DateTime(1992, 3, 21),
      fechaIngresoEmpresa: DateTime(2024, 7, 19),
    ),
    UserEntity(
      idUsuario: 'uuid-seg-012',
      usernameAcceso: 'contador1',
      nombresCompletos: 'Lucia Herrera',
      emailContacto: 'lherrera@huntay.com',
      estadoUsuarioActivo: true,
      roles: ['Contador'],
      token: 'mock_jwt_contador_huntay_012',
      numeroDocumentoIdentidad: '12131415',
      fechaNacimiento: DateTime(1990, 6, 25),
      fechaIngresoEmpresa: DateTime(2020, 11, 2),
    ),
  ];

  static final Map<String, Set<String>> _userPermissions = {
    'uuid-seg-001': {
      'dashboard',
      'gestion_usuario',
      'reporte_ventas',
      'inventario_productos',
      'categorias',
      'ventas',
      'datos_cliente',
      'forma_pago',
      'tipo_doc',
    },
    'uuid-seg-002': {
      'dashboard',
      'movimiento_diario',
      'solicitud_cotizacion',
      'ventas',
      'datos_cliente',
      'forma_pago',
      'tipo_doc',
    },
    'uuid-seg-003': <String>{},
    'uuid-seg-004': {
      'dashboard',
      'solicitud_cotizacion',
      'ventas',
      'datos_cliente',
      'tipo_doc',
    },
    'uuid-seg-005': {
      'dashboard',
      'reporte_ventas',
      'movimiento_diario',
      'inventario_productos',
      'categorias',
      'prestamos',
      'pagos_proyectados',
      'ahorros',
      'beneficios',
    },
    'uuid-seg-006': {
      'dashboard',
      'gestion_usuario',
      'reporte_ventas',
      'movimiento_diario',
      'inventario_productos',
      'categorias',
    },
    'uuid-seg-007': {
      'solicitud_cotizacion',
      'ventas',
      'datos_cliente',
      'tipo_doc',
    },
    'uuid-seg-008': {
      'dashboard',
      'solicitud_cotizacion',
      'ventas',
      'datos_cliente',
      'tipo_doc',
    },
    'uuid-seg-009': {
      'dashboard',
      'reporte_ventas',
      'ventas',
      'datos_cliente',
    },
    'uuid-seg-010': {
      'dashboard',
      'gestion_usuario',
      'movimiento_diario',
      'reporte_ventas',
      'inventario_productos',
      'categorias',
      'plan_contable',
    },
    'uuid-seg-011': {
      'dashboard',
      'reporte_ventas',
    },
    'uuid-seg-012': {
      'dashboard',
      'movimiento_diario',
      'plan_contable',
      'reporte_ventas',
      'inventario_productos',
      'categorias',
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
      final match = RegExp(r'^uuid-seg-(\d+)$').firstMatch(user.idUsuario);
      if (match == null) return currentMax;
      final parsed = int.tryParse(match.group(1) ?? '0') ?? 0;
      return parsed > currentMax ? parsed : currentMax;
    });
    final next = (maxNumericId + 1).toString().padLeft(3, '0');
    return 'uuid-seg-$next';
  }
}

