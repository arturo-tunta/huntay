import '../entities/user_entity.dart';

/// Contrato del repositorio de autenticación.
///
/// La implementación concreta vive en la capa de datos.
/// Esto permite cambiar el origen (mock → API REST) sin tocar dominio ni BLoC.
abstract class AuthRepository {
  /// Autentica con [username] (username_acceso) y [password].
  ///
  /// Lanza [UserDisabledException] si estado_usuario_activo = false.
  /// Lanza [InvalidCredentialsException] si las credenciales no coinciden.
  Future<UserEntity> login({
    required String username,
    required String password,
  });
  Future<void> logout();

  /// Envía código de verificación al [email] del usuario.
  /// Lanza [EmailNotFoundException] si el email no está registrado.
  Future<void> sendVerificationCode({required String email});

  /// Verifica el [code] enviado al [email].
  /// Lanza [InvalidCodeException] si el código no coincide.
  Future<void> verifyCode({required String email, required String code});

  /// Actualiza la contraseña del usuario identificado por [email].
  Future<void> updatePassword({
    required String email,
    required String newPassword,
  });
}

// ── Excepciones tipadas del dominio ─────────────────────────────────────────

/// El usuario existe pero está deshabilitado (estado_usuario_activo = false).
class UserDisabledException implements Exception {
  const UserDisabledException();
}

/// Las credenciales no coinciden con ningún usuario activo.
class InvalidCredentialsException implements Exception {
  const InvalidCredentialsException();
}

/// El email no está registrado en SEG_Usuarios.
class EmailNotFoundException implements Exception {
  const EmailNotFoundException();
}

/// El código OTP no coincide con el enviado.
class InvalidCodeException implements Exception {
  const InvalidCodeException();
}
