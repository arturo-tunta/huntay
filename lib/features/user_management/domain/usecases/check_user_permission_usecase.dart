import '../repositories/user_management_repository.dart';

/// Caso de uso: Verificar si un usuario tiene un permiso específico.
///
/// Retorna true si el usuario tiene el permiso, false en caso contrario.
class CheckUserPermissionUsecase {
  const CheckUserPermissionUsecase(this._repository);

  final UserManagementRepository _repository;

  /// Verifica si [idUsuario] tiene el permiso [permissionId].
  Future<bool> call({
    required String idUsuario,
    required String permissionId,
  }) async {
    try {
      final permissions = await _repository.getAssignedPermissions(
        idUsuario: idUsuario,
      );
      return permissions.contains(permissionId);
    } catch (e) {
      return false;
    }
  }
}

