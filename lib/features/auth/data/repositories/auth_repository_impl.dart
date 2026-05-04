import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

/// Implementación MOCK del repositorio de autenticación.
///
/// Simula la base de datos SEG_Usuarios + SEG_Roles + SEG_Usuario_Roles.
/// Cuando el backend esté listo, solo se reemplaza esta clase.
class AuthRepositoryImpl implements AuthRepository {
  // ── Datos mock (simulan SEG_Usuarios + SEG_Roles) ───────────────────────
  static final _mockUsers = [
    {
      'id_usuario': 'uuid-seg-001',
      'username_acceso': 'admin',
      'password': 'admin123', // solo en mock; en producción es hash
      'nombres_completos': 'Administrador Principal',
      'email_contacto': 'admin@huntay.com',
      'numero_documento_identidad': '12345678',
      'fecha_nacimiento_usuario': '1990-05-15',
      'fecha_ingreso_empresa': '2020-01-10',
      'estado_usuario_activo': true,
      'roles': ['Administrador'],
      'token': 'mock_jwt_admin_huntay_001',
    },
    {
      'id_usuario': 'uuid-seg-002',
      'username_acceso': 'cajero1',
      'password': 'cajero123',
      'nombres_completos': 'Juan Carlos Mamani',
      'email_contacto': 'jmamani@huntay.com',
      'numero_documento_identidad': '87654321',
      'fecha_nacimiento_usuario': '1995-08-22',
      'fecha_ingreso_empresa': '2022-03-01',
      'estado_usuario_activo': true,
      'roles': ['Cajero'],
      'token': 'mock_jwt_cajero_huntay_002',
    },
    {
      'id_usuario': 'uuid-seg-003',
      'username_acceso': 'pedro.quispe',
      'password': 'pedro123',
      'nombres_completos': 'Pedro Quispe Flores',
      'email_contacto': 'pquispe@huntay.com',
      'numero_documento_identidad': '11223344',
      'fecha_nacimiento_usuario': '1988-12-03',
      'fecha_ingreso_empresa': '2019-07-15',
      'estado_usuario_activo': false, // ← Simula "Usuario deshabilitado"
      'roles': [],
      'token': '',
    },
    {
      'id_usuario': 'uuid-seg-004',
      'username_acceso': 'vendedor1',
      'password': 'vendedor123',
      'nombres_completos': 'Camila Salazar',
      'email_contacto': 'csalazar@huntay.com',
      'numero_documento_identidad': '44556677',
      'fecha_nacimiento_usuario': '1996-11-14',
      'fecha_ingreso_empresa': '2021-09-13',
      'estado_usuario_activo': true,
      'roles': ['Vendedor'],
      'token': 'mock_jwt_vendedor_huntay_004',
    },
    {
      'id_usuario': 'uuid-seg-005',
      'username_acceso': 'gerente1',
      'password': 'gerente123',
      'nombres_completos': 'Alberto Morales',
      'email_contacto': 'amorales@huntay.com',
      'numero_documento_identidad': '55667788',
      'fecha_nacimiento_usuario': '1987-04-09',
      'fecha_ingreso_empresa': '2018-06-20',
      'estado_usuario_activo': true,
      'roles': ['Gerente'],
      'token': 'mock_jwt_gerente_huntay_005',
    },
    {
      'id_usuario': 'uuid-seg-006',
      'username_acceso': 'admin2',
      'password': 'admin2123',
      'nombres_completos': 'Elena Torres',
      'email_contacto': 'etorres@huntay.com',
      'numero_documento_identidad': '66778899',
      'fecha_nacimiento_usuario': '1991-02-18',
      'fecha_ingreso_empresa': '2023-01-12',
      'estado_usuario_activo': true,
      'roles': ['Administrador'],
      'token': 'mock_jwt_admin_huntay_006',
    },
    {
      'id_usuario': 'uuid-seg-007',
      'username_acceso': 'vendedor2',
      'password': 'vendedor2123',
      'nombres_completos': 'Elias Rodriguez',
      'email_contacto': 'erodriguez@huntay.com',
      'numero_documento_identidad': '77889900',
      'fecha_nacimiento_usuario': '1994-07-03',
      'fecha_ingreso_empresa': '2022-08-08',
      'estado_usuario_activo': true,
      'roles': ['Vendedor'],
      'token': 'mock_jwt_vendedor_huntay_007',
    },
    {
      'id_usuario': 'uuid-seg-008',
      'username_acceso': 'vendedor3',
      'password': 'vendedor3123',
      'nombres_completos': 'Rosa Quispe',
      'email_contacto': 'rquispe@huntay.com',
      'numero_documento_identidad': '88990011',
      'fecha_nacimiento_usuario': '1993-09-27',
      'fecha_ingreso_empresa': '2024-02-15',
      'estado_usuario_activo': false,
      'roles': ['Vendedor'],
      'token': '',
    },
    {
      'id_usuario': 'uuid-seg-009',
      'username_acceso': 'vendedor4',
      'password': 'vendedor4123',
      'nombres_completos': 'Daniel Rojas',
      'email_contacto': 'drojas@huntay.com',
      'numero_documento_identidad': '99001122',
      'fecha_nacimiento_usuario': '1997-01-30',
      'fecha_ingreso_empresa': '2023-10-05',
      'estado_usuario_activo': true,
      'roles': ['Vendedor'],
      'token': 'mock_jwt_vendedor_huntay_009',
    },
    {
      'id_usuario': 'uuid-seg-010',
      'username_acceso': 'admin3',
      'password': 'admin3123',
      'nombres_completos': 'Sofia Mendoza',
      'email_contacto': 'smendoza@huntay.com',
      'numero_documento_identidad': '10111213',
      'fecha_nacimiento_usuario': '1989-10-11',
      'fecha_ingreso_empresa': '2021-05-17',
      'estado_usuario_activo': true,
      'roles': ['Administrador'],
      'token': 'mock_jwt_admin_huntay_010',
    },
    {
      'id_usuario': 'uuid-seg-011',
      'username_acceso': 'consultor1',
      'password': 'consultor123',
      'nombres_completos': 'Marco Estrada',
      'email_contacto': 'mestrada@huntay.com',
      'numero_documento_identidad': '11121314',
      'fecha_nacimiento_usuario': '1992-03-21',
      'fecha_ingreso_empresa': '2024-07-19',
      'estado_usuario_activo': true,
      'roles': ['Consultor'],
      'token': 'mock_jwt_consultor_huntay_011',
    },
    {
      'id_usuario': 'uuid-seg-012',
      'username_acceso': 'contador1',
      'password': 'contador123',
      'nombres_completos': 'Lucia Herrera',
      'email_contacto': 'lherrera@huntay.com',
      'numero_documento_identidad': '12131415',
      'fecha_nacimiento_usuario': '1990-06-25',
      'fecha_ingreso_empresa': '2020-11-02',
      'estado_usuario_activo': true,
      'roles': ['Contador'],
      'token': 'mock_jwt_contador_huntay_012',
    },
  ];

  @override
  Future<UserEntity> login({
    required String username,
    required String password,
  }) async {
    // Simulación de latencia de red
    await Future.delayed(const Duration(milliseconds: 1200));

    // Buscar usuario por username_acceso
    final match = _mockUsers.where(
      (u) => u['username_acceso'] == username.trim().toLowerCase(),
    );

    if (match.isEmpty) throw const InvalidCredentialsException();

    final userData = match.first;

    // Verificar estado_usuario_activo ANTES de validar password
    if (userData['estado_usuario_activo'] == false) {
      throw const UserDisabledException();
    }

    // Validar contraseña
    if (userData['password'] != password) {
      throw const InvalidCredentialsException();
    }

    return UserModel.fromJson(userData);
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> sendVerificationCode({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 1000));

    final exists = _mockUsers.any(
      (u) =>
          (u['email_contacto'] as String).toLowerCase() ==
          email.trim().toLowerCase(),
    );

    if (!exists) throw const EmailNotFoundException();
    // Mock: el código siempre es '123456', en producción se envía por email/SMS
  }

  @override
  Future<void> verifyCode({
    required String email,
    required String code,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Mock: código válido siempre es '123456'
    if (code.trim() != '123456') throw const InvalidCodeException();
  }

  @override
  Future<void> updatePassword({
    required String email,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Mutación directa del mapa mock (simulando UPDATE en SEG_Usuarios)
    final user = _mockUsers.firstWhere(
      (u) =>
          (u['email_contacto'] as String).toLowerCase() ==
          email.trim().toLowerCase(),
      orElse: () => {},
    );

    if (user.isNotEmpty) {
      user['password'] = newPassword;
    }
  }
}

