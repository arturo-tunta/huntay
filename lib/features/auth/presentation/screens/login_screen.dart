import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../../../home/presentation/bloc/dashboard_access_bloc.dart';
import '../../../user_management/data/repositories/user_management_repository_impl.dart';
import '../../../user_management/domain/usecases/check_user_permission_usecase.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocusNode = FocusNode();
  bool _rememberUser = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      HuntaySnackbar.warning(
        title: 'Campos requeridos',
        description: 'Por favor completa usuario y contraseña.',
      ).show(context);
      return;
    }

    context.read<AuthBloc>().add(
          AuthLoginRequested(
            username: username,
            password: password,
            rememberUser: _rememberUser,
          ),
        );
  }

  // ── Fecha dinámica en español ──────────────────────────────────────────
  String _getFormattedDate() {
    final now = DateTime.now();
    const days = [
      'Lunes', 'Martes', 'Miércoles', 'Jueves',
      'Viernes', 'Sábado', 'Domingo',
    ];
    const months = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
    ];
    return '${days[now.weekday - 1]} ${now.day} de ${months[now.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthInvalidCredentials) {
          HuntaySnackbar.error(
            title: 'Credenciales incorrectas',
            description: 'Verifica tu usuario y contraseña.',
          ).show(context);
        }
        if (state is AuthError) {
          HuntaySnackbar.error(
            title: 'Error inesperado',
            description: state.message,
          ).show(context);
        }
        if (state is AuthSuccess) {
          // Navegar al Home reemplazando la pantalla de login
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => BlocProvider(
                create: (_) => DashboardAccessBloc(
                  checkPermission: CheckUserPermissionUsecase(
                    UserManagementRepositoryImpl(),
                  ),
                ),
                child: HomeScreen(user: state.user),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        final isDisabled = state is AuthUserDisabled;

        return Scaffold(
          backgroundColor: Colors.white,
          // Banner persistente al fondo cuando el usuario está deshabilitado
          bottomNavigationBar:
              isDisabled ? const _DisabledUserBanner() : null,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Logo ──────────────────────────────────────────────
                  const HuntayLogo(),
                  const SizedBox(height: 36),

                  // ── Título ────────────────────────────────────────────
                  const Text(
                    '¿Cual es mi\nmeta de\nHoy?',
                    style: TextStyle(
                      fontFamily: 'Acre',
                      fontSize: 42,
                      fontWeight: FontWeight.w300,
                      color: Color(0xFF333333),
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // ── Fecha dinámica ────────────────────────────────────
                  Text(
                    _getFormattedDate(),
                    style: const TextStyle(
                      fontFamily: 'Acre',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // ── Campo: Usuario ────────────────────────────────────
                  HuntayTextField(
                    hintText: 'Usuario',
                    controller: _usernameController,
                    prefixIcon: Icons.person_outline,
                    enabled: !isLoading,
                    textInputAction: TextInputAction.next,
                    onSubmitted: (_) => _passwordFocusNode.requestFocus(),
                  ),
                  const SizedBox(height: 14),

                  // ── Campo: Contraseña (flecha → submit) ───────────────
                  HuntayTextField.password(
                    hintText: 'Contraseña',
                    controller: _passwordController,
                    focusNode: _passwordFocusNode,
                    enabled: !isLoading,
                    onSuffixTap: isLoading ? null : _submit,
                    onSubmitted: isLoading ? null : (_) => _submit(),
                  ),
                  const SizedBox(height: 16),

                  // ── Recordar usuario ──────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'Recordar usuario',
                        style: TextStyle(
                          fontFamily: 'Acre',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF555555),
                        ),
                      ),
                      HuntayCheckbox(
                        value: _rememberUser,
                        onChanged: isLoading
                            ? null
                            : (val) =>
                                setState(() => _rememberUser = val),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // ── ¿Olvidaste tu contraseña? ─────────────────────────
                  Center(
                    child: TextButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const ForgotPasswordScreen(),
                                  // ForgotPasswordScreen provee su propio BlocProvider
                                ),
                              );
                            },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        '¿Olvidaste tu contraseña?',
                        style: TextStyle(
                          fontFamily: 'Acre',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF333333),
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xFF333333),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ── Indicador de carga ────────────────────────────────
                  if (isLoading)
                    const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFE1251B),
                        strokeWidth: 2.5,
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


// ── Widget: Banner "Usuario deshabilitado" ───────────────────────────────────
// Responde al estado AuthUserDisabled (estado_usuario_activo = false)

class _DisabledUserBanner extends StatelessWidget {
  const _DisabledUserBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFD64545),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Usuario deshabilitado',
              style: TextStyle(
                fontFamily: 'Acre',
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Contactar con soporte',
              style: TextStyle(
                fontFamily: 'Acre',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

