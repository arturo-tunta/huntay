import '../../../auth/domain/entities/user_entity.dart';
import '../repositories/user_management_repository.dart';

class CreateUserUsecase {
  const CreateUserUsecase(this._repository);

  final UserManagementRepository _repository;

  Future<UserEntity> call({
    required String usernameAcceso,
    required String password,
    required String nombresCompletos,
    required String emailContacto,
    required DateTime fechaNacimiento,
    required DateTime fechaIngresoEmpresa,
    required String numeroDocumentoIdentidad,
    required bool estadoUsuarioActivo,
    List<String> roles = const ['Vendedor'],
  }) {
    return _repository.createUser(
      usernameAcceso: usernameAcceso,
      password: password,
      nombresCompletos: nombresCompletos,
      emailContacto: emailContacto,
      fechaNacimiento: fechaNacimiento,
      fechaIngresoEmpresa: fechaIngresoEmpresa,
      numeroDocumentoIdentidad: numeroDocumentoIdentidad,
      estadoUsuarioActivo: estadoUsuarioActivo,
      roles: roles,
    );
  }
}

