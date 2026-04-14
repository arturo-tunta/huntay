import '../../domain/entities/user_entity.dart';

/// Modelo de datos que extiende [UserEntity].
///
/// Añade serialización JSON para cuando se conecte el backend.
/// En mock, se construye directamente desde el mapa de datos locales.
class UserModel extends UserEntity {
  const UserModel({
    required super.idUsuario,
    required super.usernameAcceso,
    required super.nombresCompletos,
    required super.emailContacto,
    required super.estadoUsuarioActivo,
    required super.roles,
    required super.token,
    super.numeroDocumentoIdentidad,
    super.fechaNacimiento,
    super.fechaIngresoEmpresa,
  });

  /// Construye el modelo desde un mapa JSON (respuesta del backend).
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      idUsuario: json['id_usuario'] as String,
      usernameAcceso: json['username_acceso'] as String,
      nombresCompletos: json['nombres_completos'] as String,
      emailContacto: json['email_contacto'] as String,
      estadoUsuarioActivo: json['estado_usuario_activo'] as bool,
      roles: List<String>.from(json['roles'] as List),
      token: json['token'] as String? ?? '',
      numeroDocumentoIdentidad:
          json['numero_documento_identidad'] as String?,
      fechaNacimiento: json['fecha_nacimiento_usuario'] != null
          ? DateTime.tryParse(json['fecha_nacimiento_usuario'] as String)
          : null,
      fechaIngresoEmpresa: json['fecha_ingreso_empresa'] != null
          ? DateTime.tryParse(json['fecha_ingreso_empresa'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id_usuario': idUsuario,
        'username_acceso': usernameAcceso,
        'nombres_completos': nombresCompletos,
        'email_contacto': emailContacto,
        'estado_usuario_activo': estadoUsuarioActivo,
        'roles': roles,
        'token': token,
        'numero_documento_identidad': numeroDocumentoIdentidad,
      };
}

