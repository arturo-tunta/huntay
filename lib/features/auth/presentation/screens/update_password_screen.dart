import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../bloc/forgot_password_bloc.dart';
import '../bloc/forgot_password_event.dart';
import '../bloc/forgot_password_state.dart';

/// Pantalla para ingresar y confirmar la nueva contraseña.
/// Recibe el [ForgotPasswordBloc] via [BlocProvider.value] desde [ForgotPasswordScreen].
class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key, required this.email});

  /// Email verificado en la pantalla anterior (paso OTP).
  final String email;

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _confirmFocusNode = FocusNode();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _confirmFocusNode.dispose();
    super.dispose();
  }

  void _continuar() {
    context.read<ForgotPasswordBloc>().add(
          ForgotPasswordUpdateRequested(
            email: widget.email,
            newPassword: _newPasswordController.text,
            confirmPassword: _confirmPasswordController.text,
          ),
        );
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
        if (state is ForgotPasswordPasswordUpdated) {
          HuntaySnackbar.success(
            title: 'Contraseña actualizada',
            description: 'Ya puedes iniciar sesión con tu nueva contraseña.',
          ).show(context);
          // Volver al Login (primera ruta en el stack)
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      },
      builder: (context, state) {
        final isLoading = state is ForgotPasswordLoading;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: Color(0xFF333333),
              ),
              onPressed: isLoading ? null : () => Navigator.of(context).pop(),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 8),

                  // ── Logo centrado ──────────────────────────────────
                  const Center(child: HuntayLogo()),
                  const SizedBox(height: 40),

                  // ── Título ────────────────────────────────────────
                  const Text(
                    'Actualizar contraseña',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Acre',
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 36),

                  // ── Nueva contraseña ──────────────────────────────
                  HuntayTextField.password(
                    hintText: 'Nueva contraseña',
                    controller: _newPasswordController,
                    enabled: !isLoading,
                    onSuffixTap: isLoading
                        ? null
                        : () => _confirmFocusNode.requestFocus(),
                    onSubmitted: isLoading
                        ? null
                        : (_) => _confirmFocusNode.requestFocus(),
                  ),
                  const SizedBox(height: 14),

                  // ── Repetir contraseña ────────────────────────────
                  HuntayTextField.password(
                    hintText: 'Repetir nueva contraseña',
                    controller: _confirmPasswordController,
                    focusNode: _confirmFocusNode,
                    enabled: !isLoading,
                    onSuffixTap: isLoading ? null : _continuar,
                    onSubmitted: isLoading ? null : (_) => _continuar(),
                  ),
                  const SizedBox(height: 40),

                  // ── Botón Continuar ───────────────────────────────
                  if (isLoading)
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
                        onPressed: _continuar,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// (Logo centralizado usando HuntayLogo de core/widgets)

