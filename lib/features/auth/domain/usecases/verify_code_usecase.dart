import '../repositories/auth_repository.dart';

class VerifyCodeUsecase {
  const VerifyCodeUsecase(this._repository);
  final AuthRepository _repository;

  Future<void> call({required String email, required String code}) =>
      _repository.verifyCode(email: email, code: code);
}

