import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/send_verification_code_usecase.dart';
import '../../domain/usecases/update_password_usecase.dart';
import '../../domain/usecases/verify_code_usecase.dart';
import 'forgot_password_event.dart';
import 'forgot_password_state.dart';

class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc({
    required SendVerificationCodeUsecase sendVerificationCode,
    required VerifyCodeUsecase verifyCode,
    required UpdatePasswordUsecase updatePassword,
  })  : _sendVerificationCode = sendVerificationCode,
        _verifyCode = verifyCode,
        _updatePassword = updatePassword,
        super(const ForgotPasswordInitial()) {
    on<ForgotPasswordSendCodeRequested>(_onSendCodeRequested);
    on<ForgotPasswordVerifyCodeRequested>(_onVerifyCodeRequested);
    on<ForgotPasswordUpdateRequested>(_onUpdateRequested);
  }

  final SendVerificationCodeUsecase _sendVerificationCode;
  final VerifyCodeUsecase _verifyCode;
  final UpdatePasswordUsecase _updatePassword;

  Future<void> _onSendCodeRequested(
    ForgotPasswordSendCodeRequested event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    emit(const ForgotPasswordLoading());
    try {
      await _sendVerificationCode(email: event.email);
      emit(ForgotPasswordCodeSent(event.email));
    } on EmailNotFoundException {
      emit(const ForgotPasswordError(
        message: 'El correo no está registrado en el sistema.',
        type: ForgotPasswordErrorType.emailNotFound,
      ));
    } catch (e) {
      emit(ForgotPasswordError(message: e.toString(), type: ForgotPasswordErrorType.unknown));
    }
  }

  Future<void> _onVerifyCodeRequested(
    ForgotPasswordVerifyCodeRequested event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    emit(const ForgotPasswordLoading());
    try {
      await _verifyCode(email: event.email, code: event.code);
      emit(ForgotPasswordCodeVerified(event.email));
    } on InvalidCodeException {
      emit(const ForgotPasswordError(
        message: 'El código ingresado no es válido. Inténtalo de nuevo.',
        type: ForgotPasswordErrorType.invalidCode,
      ));
    } catch (e) {
      emit(ForgotPasswordError(message: e.toString(), type: ForgotPasswordErrorType.unknown));
    }
  }

  Future<void> _onUpdateRequested(
    ForgotPasswordUpdateRequested event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    if (event.newPassword.length < 6) {
      emit(const ForgotPasswordError(
        message: 'La contraseña debe tener al menos 6 caracteres.',
        type: ForgotPasswordErrorType.passwordTooShort,
      ));
      return;
    }
    if (event.newPassword != event.confirmPassword) {
      emit(const ForgotPasswordError(
        message: 'Las contraseñas no coinciden.',
        type: ForgotPasswordErrorType.passwordMismatch,
      ));
      return;
    }
    emit(const ForgotPasswordLoading());
    try {
      await _updatePassword(email: event.email, newPassword: event.newPassword);
      emit(const ForgotPasswordPasswordUpdated());
    } catch (e) {
      emit(ForgotPasswordError(message: e.toString(), type: ForgotPasswordErrorType.unknown));
    }
  }
}

