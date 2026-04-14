import '../repositories/user_management_repository.dart';

class GetAssignedPermissionsUsecase {
  const GetAssignedPermissionsUsecase(this._repository);

  final UserManagementRepository _repository;

  Future<Set<String>> loadAssignedPermissions({String? idUsuario, String? idItem}) {
    return _repository.getAssignedPermissions(
      idUsuario: idUsuario,
      idItem: idItem,
    );
  }

  Future<void> saveAssignedPermissions({
    required Set<String> permissionIds,
    String? idUsuario,
    String? idItem,
  }) {
    return _repository.saveAssignedPermissions(
      permissionIds: permissionIds,
      idUsuario: idUsuario,
      idItem: idItem,
    );
  }
}


