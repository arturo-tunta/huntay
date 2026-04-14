import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

/// El usuario presionó "Iniciar sesión" o la flecha del campo contraseña.
class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({
    required this.username,
    required this.password,
    this.rememberUser = false,
  });

  /// SEG_Usuarios.username_acceso
  final String username;

  /// Contraseña en texto plano (el repo mock la compara; en prod se hashea)
  final String password;

  /// "Recordar usuario"
  final bool rememberUser;

  @override
  List<Object?> get props => [username, password, rememberUser];
}

/// El usuario cerró sesión.
class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

