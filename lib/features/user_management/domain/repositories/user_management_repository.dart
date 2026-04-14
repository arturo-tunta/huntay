import '../../../auth/domain/entities/user_entity.dart';

/// Contrato del repositorio de gestión de usuarios.
/// Opera sobre SEG_Usuarios + SEG_Roles + SEG_Usuario_Roles.
abstract class UserManagementRepository {
  /// Retorna todos los usuarios del sistema.
  Future<List<UserEntity>> getUsers();

  /// Crea un nuevo usuario del sistema y retorna la entidad creada.
  Future<UserEntity> createUser({
    required String usernameAcceso,
    required String password,
    required String nombresCompletos,
    required String emailContacto,
    required DateTime fechaNacimiento,
    required DateTime fechaIngresoEmpresa,
    required String numeroDocumentoIdentidad,
    required bool estadoUsuarioActivo,
    required List<String> roles,
  });

  /// Activa o desactiva a un usuario (estado_usuario_activo).
  /// Retorna la entidad actualizada.
  Future<UserEntity> toggleUserStatus(String idUsuario);

  /// Obtiene permisos asignados para un usuario o un item.
  Future<Set<String>> getAssignedPermissions({
    String? idUsuario,
    String? idItem,
  });

  /// Persiste permisos asignados para un usuario o un item.
  Future<void> saveAssignedPermissions({
    required Set<String> permissionIds,
    String? idUsuario,
    String? idItem,
  });
}

