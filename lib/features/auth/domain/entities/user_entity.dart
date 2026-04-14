import 'package:equatable/equatable.dart';

/// Entidad de usuario autenticado — basada en SEG_Usuarios + SEG_Roles.
///
/// No almacena password_hash. El token es el identificador de sesión
/// que devolverá el backend (mock por ahora).
class UserEntity extends Equatable {
  const UserEntity({
    required this.idUsuario,
    required this.usernameAcceso,
    required this.nombresCompletos,
    required this.emailContacto,
    required this.estadoUsuarioActivo,
    required this.roles,
    required this.token,
    this.numeroDocumentoIdentidad,
    this.fechaNacimiento,
    this.fechaIngresoEmpresa,
  });

  /// SEG_Usuarios.id_usuario
  final String idUsuario;

  /// SEG_Usuarios.username_acceso
  final String usernameAcceso;

  /// SEG_Usuarios.nombres_completos
  final String nombresCompletos;

  /// SEG_Usuarios.email_contacto
  final String emailContacto;

  /// SEG_Usuarios.estado_usuario_activo
  final bool estadoUsuarioActivo;

  /// Nombres de roles desde SEG_Roles vía SEG_Usuario_Roles
  final List<String> roles;

  /// Token de sesión (JWT en producción)
  final String token;

  /// SEG_Usuarios.numero_documento_identidad
  final String? numeroDocumentoIdentidad;

  /// SEG_Usuarios.fecha_nacimiento_usuario
  final DateTime? fechaNacimiento;

  /// SEG_Usuarios.fecha_ingreso_empresa
  final DateTime? fechaIngresoEmpresa;

  @override
  List<Object?> get props => [
        idUsuario,
        usernameAcceso,
        nombresCompletos,
        emailContacto,
        estadoUsuarioActivo,
        roles,
        token,
      ];
}

