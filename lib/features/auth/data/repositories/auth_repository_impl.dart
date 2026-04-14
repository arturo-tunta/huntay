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

