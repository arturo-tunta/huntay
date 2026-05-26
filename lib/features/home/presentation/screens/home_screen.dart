import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../user_management/data/repositories/user_management_repository_impl.dart';
import '../../../user_management/domain/usecases/get_users_usecase.dart';
import '../../../user_management/domain/usecases/toggle_user_status_usecase.dart';
import '../../../user_management/presentation/bloc/user_management_bloc.dart';
import '../../../user_management/presentation/bloc/user_management_event.dart';
import '../../../user_management/presentation/screens/user_management_screen.dart';
import '../../../movimiento_diario/data/repositories/movimiento_diario_repository_impl.dart';
import '../../../movimiento_diario/domain/usecases/delete_movimiento_diario_usecase.dart';
import '../../../movimiento_diario/domain/usecases/get_periodos_movimiento_usecase.dart';
import '../../../movimiento_diario/presentation/bloc/movimiento_diario_bloc.dart';
import '../../../movimiento_diario/presentation/bloc/movimiento_diario_event.dart';
import '../../../movimiento_diario/presentation/screens/movimiento_diario_screen.dart';
import '../bloc/dashboard_access_bloc.dart';
import '../bloc/dashboard_access_event.dart';
import '../bloc/dashboard_access_state.dart';

/// Pantalla de inicio post-login.
///
/// Muestra opciones según el rol del usuario (SEG_Roles):
/// - Administrador → ambas tarjetas (Gestión + Dashboard)
/// - Otros roles  → solo Dashboard
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.user});

  /// Usuario autenticado, viene del [AuthBloc] tras login exitoso.
  final UserEntity user;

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

  bool get _isAdmin => user.roles.contains('Administrador');

  void _navigateToDashboard(BuildContext context) {
    // Solicitar al BLoC que verifique acceso
    context.read<DashboardAccessBloc>().add(
          CheckDashboardAccessRequested(idUsuario: user.idUsuario),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DashboardAccessBloc, DashboardAccessState>(
      listener: (context, state) {
        if (state is DashboardAccessDenied) {
          // Mostrar error si no tiene permiso
          HuntaySnackbar.error(
            title: 'Acceso denegado',
            description: state.message,
          ).show(context);
        } else if (state is DashboardAccessGranted) {
          // Navegar al dashboard si tiene permiso
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) {
                final movRepo = MovimientoDiarioRepositoryImpl();
                return BlocProvider(
                  create: (_) => MovimientoDiarioBloc(
                    getPeriodos: GetPeriodosMovimientoUsecase(movRepo),
                    getSnapshot: ({required idPeriodo}) =>
                        movRepo.getSnapshotByPeriodo(idPeriodo: idPeriodo),
                    deleteMovimiento: DeleteMovimientoDiarioUsecase(movRepo),
                  )..add(const MovimientoDiarioLoadRequested()),
                  child: MovimientoDiarioScreen(user: user),
                );
              },
            ),
          );
        }
      },
      child: _buildScaffold(context),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Icono de menú ──────────────────────────────────────
              IconButton(
                icon: const Icon(
                  Icons.apps_rounded,
                  color: Color(0xFF333333),
                  size: 28,
                ),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                onPressed: () {
                  // TODO: abrir menú lateral o navegación
                },
              ),
              const SizedBox(height: 16),

              // ── Logo Huntay ───────────────────────────────────────
              const HuntayLogo(),
              const SizedBox(height: 40),

              // ── Saludo ────────────────────────────────────────────
              const Text(
                'Hola',
                style: TextStyle(
                  fontFamily: 'Acre',
                  fontSize: 44,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF212121),
                  height: 1.0,
                ),
              ),
              Text(
                user.nombresCompletos,
                style: const TextStyle(
                  fontFamily: 'Acre',
                  fontSize: 28,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF212121),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),

              // ── Fecha y pregunta ──────────────────────────────────
              Text(
                'Hoy es ${_getFormattedDate()}',
                style: const TextStyle(
                  fontFamily: 'Acre',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF9E9E9E),
                ),
              ),
              const Text(
                '¿Que deseas hacer hoy?',
                style: TextStyle(
                  fontFamily: 'Acre',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF9E9E9E),
                ),
              ),

              const Spacer(),

              // ── Tarjetas según rol ────────────────────────────────
              // Solo Administrador ve "Gestión de usuarios"
              if (_isAdmin) ...[
                HuntayActionCard.outline(
                  title: 'Gestión de usuarios',
                  subtitle:
                      'Asignar roles, crear nuevos accesos y\ngestionar permisos de colaborador',
                  icon: const Icon(
                    Icons.groups_outlined,
                    color: Color(0xFFE1251B),
                    size: 36,
                  ),
                  onTap: () {
                    final repo = UserManagementRepositoryImpl();
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (_) => UserManagementBloc(
                            getUsers: GetUsersUsecase(repo),
                            toggleUserStatus: ToggleUserStatusUsecase(repo),
                          )..add(const UserManagementLoadRequested()),
                          child: const UserManagementScreen(),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
              ],

              // Todos los roles ven "Ingresar al Dashboard"
              HuntayActionCard.filled(
                title: 'Ingresar al Dashboard',
                subtitle:
                    'Consultar ingresos, egresos, prestamos\ny estadísticas financieras.',
                icon: const Icon(
                  Icons.bar_chart,
                  color: Colors.white,
                  size: 36,
                ),
                onTap: () => _navigateToDashboard(context),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// (Logo usando HuntayLogo de core/widgets — sin duplicados)

