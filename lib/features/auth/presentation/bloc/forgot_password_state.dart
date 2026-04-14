import 'package:equatable/equatable.dart';

abstract class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();
  @override
  List<Object?> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordState {
  const ForgotPasswordInitial();
}

class ForgotPasswordLoading extends ForgotPasswordState {
  const ForgotPasswordLoading();
}

/// Código enviado al email — cajas OTP quedan activas.
class ForgotPasswordCodeSent extends ForgotPasswordState {
  const ForgotPasswordCodeSent(this.email);
  final String email;
  @override
  List<Object?> get props => [email];
}

/// Código verificado — navegar a pantalla de nueva contraseña.
class ForgotPasswordCodeVerified extends ForgotPasswordState {
  const ForgotPasswordCodeVerified(this.email);
  final String email;
  @override
  List<Object?> get props => [email];
}

/// Contraseña actualizada exitosamente.
class ForgotPasswordPasswordUpdated extends ForgotPasswordState {
  const ForgotPasswordPasswordUpdated();
}

class ForgotPasswordError extends ForgotPasswordState {
  const ForgotPasswordError({required this.message, required this.type});
  final String message;
  final ForgotPasswordErrorType type;
  @override
  List<Object?> get props => [message, type];
}

enum ForgotPasswordErrorType {
  emailNotFound,
  invalidCode,
  passwordMismatch,
  passwordTooShort,
  unknown,
}

