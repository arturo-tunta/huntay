import '../repositories/auth_repository.dart';

/// Caso de uso: Enviar código de verificación al email del usuario.
class SendVerificationCodeUsecase {
  const SendVerificationCodeUsecase(this._repository);
  final AuthRepository _repository;

  Future<void> call({required String email}) =>
      _repository.sendVerificationCode(email: email);
}

