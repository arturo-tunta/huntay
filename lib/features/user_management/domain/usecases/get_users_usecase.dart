import '../../../auth/domain/entities/user_entity.dart';
import '../repositories/user_management_repository.dart';

class GetUsersUsecase {
  const GetUsersUsecase(this._repository);
  final UserManagementRepository _repository;
  Future<List<UserEntity>> call() => _repository.getUsers();
}

