import '../repositories/auth_repository.dart';

class UpdatePasswordUsecase {
  const UpdatePasswordUsecase(this._repository);
  final AuthRepository _repository;

  Future<void> call({required String email, required String newPassword}) =>
      _repository.updatePassword(email: email, newPassword: newPassword);
}

