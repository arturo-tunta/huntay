import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso: Iniciar sesión.
///
/// Encapsula la lógica de autenticación para mantener
/// el BLoC limpio de reglas de negocio.
class LoginUsecase {
  const LoginUsecase(this._repository);

  final AuthRepository _repository;

  /// Llama al repositorio con [username] y [password].
  /// Propaga [UserDisabledException] o [InvalidCredentialsException].
  Future<UserEntity> call({
    required String username,
    required String password,
  }) {
    return _repository.login(username: username, password: password);
  }
}

