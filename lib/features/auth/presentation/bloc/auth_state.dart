import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

/// Estado inicial antes de cualquier acción.
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Petición de login en curso — mostrar indicador de carga.
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Login exitoso — usuario autenticado con estado_usuario_activo = true.
class AuthSuccess extends AuthState {
  const AuthSuccess(this.user);
  final UserEntity user;

  @override
  List<Object?> get props => [user];
}

/// Credenciales incorrectas (username o password no coinciden).
class AuthInvalidCredentials extends AuthState {
  const AuthInvalidCredentials();
}

/// El usuario existe pero estado_usuario_activo = false.
/// La UI mostrará el banner "Usuario deshabilitado / Contactar con soporte".
class AuthUserDisabled extends AuthState {
  const AuthUserDisabled();
}

/// Error genérico inesperado (red, servidor, etc.).
class AuthError extends AuthState {
  const AuthError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

