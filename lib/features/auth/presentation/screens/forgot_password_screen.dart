import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/send_verification_code_usecase.dart';
import '../../domain/usecases/update_password_usecase.dart';
import '../../domain/usecases/verify_code_usecase.dart';
import '../bloc/forgot_password_bloc.dart';
import '../bloc/forgot_password_event.dart';
import '../bloc/forgot_password_state.dart';
import 'update_password_screen.dart';

/// Pantalla de restablecimiento de contraseña.
/// Provee su propio [ForgotPasswordBloc] y lo comparte con [UpdatePasswordScreen].
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = AuthRepositoryImpl();
    return BlocProvider(
      create: (_) => ForgotPasswordBloc(
        sendVerificationCode: SendVerificationCodeUsecase(repo),
        verifyCode: VerifyCodeUsecase(repo),
        updatePassword: UpdatePasswordUsecase(repo),
      ),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _emailController = TextEditingController();
  String _otpValue = '';

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  bool get _isOtpComplete => _otpValue.length == 6;

  void _sendCode(ForgotPasswordState state) {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      HuntaySnackbar.warning(
        title: 'Campo requerido',
        description: 'Por favor ingresa tu correo electrónico.',
      ).show(context);
      return;
    }
    context
        .read<ForgotPasswordBloc>()
        .add(ForgotPasswordSendCodeRequested(email));
  }

  void _continuar() {
    context.read<ForgotPasswordBloc>().add(ForgotPasswordVerifyCodeRequested(
      email: _emailController.text.trim(),
      code: _otpValue,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordError) {
          HuntaySnackbar.error(
            title: 'Error',
            description: state.message,
          ).show(context);
        }
        if (state is ForgotPasswordCodeSent) {
          HuntaySnackbar.success(
            title: 'Código enviado',
            description: 'Revisa tu correo e ingresa el código.',
          ).show(context);
        }
        if (state is ForgotPasswordCodeVerified) {
          // Navegar a UpdatePasswordScreen compartiendo el mismo bloc
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<ForgotPasswordBloc>(),
                child: UpdatePasswordScreen(email: state.email),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ForgotPasswordLoading;
        final codeSent = state is ForgotPasswordCodeSent ||
            state is ForgotPasswordCodeVerified;


        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new,
                  size: 20, color: Color(0xFF333333)),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 8),

                  // ── Logo centrado ──────────────────────────────────
                  const Center(child: HuntayLogo()),
                  const SizedBox(height: 40),

                  // ── Título ────────────────────────────────────────
                  const Text(
                    'Restablecer tu contraseña',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Acre',
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 36),

                  // ── Campo email ───────────────────────────────────
                  HuntayTextField.email(
                    hintText: 'Ingresa tu correo electrónico',
                    controller: _emailController,
                    enabled: !isLoading && !codeSent,
                  ),
                  const SizedBox(height: 14),

                  // ── Link "Enviar código" ───────────────────────────
                  Align(
                    alignment: Alignment.centerLeft,
                    child: isLoading && !codeSent
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Color(0xFFE1251B),
                              strokeWidth: 2,
                            ),
                          )
                        : GestureDetector(
                            onTap: (isLoading || codeSent)
                                ? null
                                : () => _sendCode(state),
                            child: Text(
                              codeSent
                                  ? '✓ Código enviado'
                                  : 'Enviar código de verificación',
                              style: TextStyle(
                                fontFamily: 'Acre',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: codeSent
                                    ? const Color(0xFF4E9A51)
                                    : const Color(0xFF333333),
                                decoration: codeSent
                                    ? TextDecoration.none
                                    : TextDecoration.underline,
                                decorationColor: const Color(0xFF333333),
                              ),
                            ),
                          ),
                  ),
                  const SizedBox(height: 32),

                  // ── OTP section ───────────────────────────────────
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Ingresar código de verificación',
                      style: TextStyle(
                        fontFamily: 'Acre',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  _OtpInput(
                    enabled: codeSent && !isLoading,
                    onChanged: (value) =>
                        setState(() => _otpValue = value),
                  ),
                  const SizedBox(height: 40),

                  // ── Botón Continuar ───────────────────────────────
                  if (isLoading && codeSent)
                    const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFE1251B),
                        strokeWidth: 2.5,
                      ),
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      child: HuntayButton.primary(
                        text: 'Continuar',
                        onPressed:
                            (codeSent && _isOtpComplete && !isLoading)
                                ? _continuar
                                : () {},
                      ),
                    ),

                  // ── Hint demo ─────────────────────────────────────
                  if (codeSent) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFFCC80)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline,
                              size: 16, color: Color(0xFFE65100)),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Código de prueba: 123456',
                              style: TextStyle(
                                fontFamily: 'Acre',
                                fontSize: 12,
                                color: Color(0xFFE65100),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}


// ── Widget: 6 cajas OTP ──────────────────────────────────────────────────────

class _OtpInput extends StatefulWidget {
  const _OtpInput({required this.onChanged, this.enabled = false});
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  State<_OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<_OtpInput> {
  final _controllers =
      List.generate(6, (_) => TextEditingController());
  final _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) { c.dispose(); }
    for (final f in _focusNodes) { f.dispose(); }
    super.dispose();
  }

  String get _code => _controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (i) {
        final borderColor = widget.enabled
            ? const Color(0xFFE1251B)
            : const Color(0xFFBDBDBD);

        return SizedBox(
          width: 44,
          height: 52,
          child: TextField(
            controller: _controllers[i],
            focusNode: _focusNodes[i],
            enabled: widget.enabled,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(1),
            ],
            style: TextStyle(
              fontFamily: 'Acre',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: widget.enabled
                  ? const Color(0xFF333333)
                  : const Color(0xFFBDBDBD),
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: widget.enabled
                  ? Colors.white
                  : const Color(0xFFF5F5F5),
              contentPadding: EdgeInsets.zero,
              counterText: '',
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: borderColor, width: 2),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: borderColor),
              ),
            ),
            onChanged: (value) {
              if (value.isNotEmpty && i < 5) {
                _focusNodes[i + 1].requestFocus();
              } else if (value.isEmpty && i > 0) {
                _focusNodes[i - 1].requestFocus();
              }
              widget.onChanged(_code);
            },
          ),
        );
      }),
    );
  }
}

