import 'package:equatable/equatable.dart';

abstract class ForgotPasswordEvent extends Equatable {
  const ForgotPasswordEvent();
  @override
  List<Object?> get props => [];
}

class ForgotPasswordSendCodeRequested extends ForgotPasswordEvent {
  const ForgotPasswordSendCodeRequested(this.email);
  final String email;
  @override
  List<Object?> get props => [email];
}

class ForgotPasswordVerifyCodeRequested extends ForgotPasswordEvent {
  const ForgotPasswordVerifyCodeRequested({
    required this.email,
    required this.code,
  });
  final String email;
  final String code;
  @override
  List<Object?> get props => [email, code];
}

class ForgotPasswordUpdateRequested extends ForgotPasswordEvent {
  const ForgotPasswordUpdateRequested({
    required this.email,
    required this.newPassword,
    required this.confirmPassword,
  });
  final String email;
  final String newPassword;
  final String confirmPassword;
  @override
  List<Object?> get props => [email, newPassword, confirmPassword];
}

