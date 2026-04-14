import '../../../auth/domain/entities/user_entity.dart';
import '../repositories/user_management_repository.dart';

class ToggleUserStatusUsecase {
  const ToggleUserStatusUsecase(this._repository);
  final UserManagementRepository _repository;
  Future<UserEntity> call(String idUsuario) =>
      _repository.toggleUserStatus(idUsuario);
}
