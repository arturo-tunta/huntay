import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/huntay_bottom_sheet.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/repositories/user_management_repository_impl.dart';
import '../../domain/usecases/create_user_usecase.dart';
import '../../domain/usecases/get_assigned_permissions_usecase.dart';
import '../bloc/create_user_bloc.dart';
import '../bloc/create_user_state.dart';
import '../bloc/user_management_bloc.dart';
import '../bloc/user_management_event.dart';
import '../bloc/user_management_state.dart';
import 'create_user_screen.dart';
import '../../../../core/widgets/swipeable_user_row.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  /// Índice de la fila expandida (muestra botones de acción).

  // ── Helpers ──────────────────────────────────────────────────────────────

  String _getInitials(String fullName) {
    final parts = fullName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return fullName[0].toUpperCase();
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '—';
    const days = ['lun', 'mar', 'mié', 'jue', 'vie', 'sáb', 'dom'];
    const months = [
      'ene', 'feb', 'mar', 'abr', 'may', 'jun',
      'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
    ];
    return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]} ${date.year.toString().substring(2)}';
  }


  // ── Filtros via BottomSheet ───────────────────────────────────────────────

  void _showRoleFilter(BuildContext context, UserManagementLoaded state) {
    final roles = ['Todos los roles', ...state.availableRoles];
    HuntayBottomSheet.showSimpleList(
      context,
      title: 'Filtrar por rol',
      items: roles,
    ).then((selected) {
      if (selected == null) return;
      if (!context.mounted) return;
      context.read<UserManagementBloc>().add(
            UserManagementRoleFilterChanged(
              selected == 'Todos los roles' ? null : selected,
            ),
          );
    });
  }

  void _showStatusFilter(BuildContext context) {
    HuntayBottomSheet.showSimpleList(
      context,
      title: 'Filtrar por estado',
      items: const ['Todos', 'Activo', 'Inactivo'],
    ).then((selected) {
      if (selected == null) return;
      if (!context.mounted) return;
      final bool? value =
          selected == 'Activo' ? true : selected == 'Inactivo' ? false : null;
      context
          .read<UserManagementBloc>()
          .add(UserManagementStatusFilterChanged(value));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserManagementBloc, UserManagementState>(
      listener: (context, state) {
        if (state is UserManagementError) {
          HuntaySnackbar.error(
            title: 'Error',
            description: state.message,
          ).show(context);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ──────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 12, 0),
                  child: Row(
                    children: [
                      const Text(
                        'Gestion de usuarios',
                        style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF212121),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close, color: Color(0xFF333333)),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),

                // ── Filtros ──────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: state is UserManagementLoaded
                      ? Row(
                          children: [
                            HuntayButton.dropdown(
                              text: state.roleFilter ?? 'Todos los roles',
                              isPrimary: false,
                              onPressed: () =>
                                  _showRoleFilter(context, state),
                            ),
                            const SizedBox(width: 12),
                            HuntayButton.dropdown(
                              text: state.statusFilter == null
                                  ? 'Estado'
                                  : state.statusFilter!
                                      ? 'Activo'
                                      : 'Inactivo',
                              isPrimary: false,
                              onPressed: () => _showStatusFilter(context),
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                ),

                const SizedBox(height: 12),

                // ── Encabezado de tabla ──────────────────────────────
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Text(
                          'Nombre',
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF9E9E9E),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Text(
                          'Rol',
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF9E9E9E),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Text(
                          'F. ingreso',
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF9E9E9E),
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  height: 8,
                  thickness: 0.5,
                  color: Color(0xFFE1251B),
                  indent: 20,
                  endIndent: 20,
                ),

                // ── Lista de usuarios ────────────────────────────────
                Expanded(
                  child: _buildBody(context, state),
                ),

                // ── Footer: Agregar usuario ──────────────────────────
                const Divider(height: 1, thickness: 0.5),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: TextButton.icon(
                      icon: const Icon(
                        Icons.add,
                        color: Color(0xFF333333),
                        size: 18,
                      ),
                      label: const Text(
                        'Agregar Usuario',
                        style: TextStyle(
                          fontFamily: HuntayTypography.fontFamily,
                          fontSize: HuntayTypography.sizeBase,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF333333),
                        ),
                      ),
                      onPressed: () {
                        final repo = UserManagementRepositoryImpl();
                        Navigator.of(context)
                            .push<bool>(
                              MaterialPageRoute(
                                builder: (_) => BlocProvider(
                                  create: (_) => CreateUserBloc(
                                    createUser: CreateUserUsecase(repo),
                                  ),
                                  child: const CreateUserScreen(),
                                ),
                              ),
                            )
                            .then((created) {
                              if (created != true || !context.mounted) return;
                              context.read<UserManagementBloc>().add(
                                    const UserManagementLoadRequested(),
                                  );
                              HuntaySnackbar.success(
                                title: 'Usuario creado',
                                description:
                                    'El nuevo usuario se agrego correctamente.',
                              ).show(context);
                            });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, UserManagementState state) {
    if (state is UserManagementInitial || state is UserManagementLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE1251B),
          strokeWidth: 2.5,
        ),
      );
    }
    if (state is UserManagementError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline,
                color: Color(0xFFE1251B), size: 40),
            const SizedBox(height: 12),
            Text(state.message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            HuntayButton.primary(
              text: 'Reintentar',
              onPressed: () => context
                  .read<UserManagementBloc>()
                  .add(const UserManagementLoadRequested()),
            ),
          ],
        ),
      );
    }

    if (state is UserManagementLoaded) {
      if (state.filteredUsers.isEmpty) {
        return const Center(
          child: Text(
            'No se encontraron usuarios',
            style: TextStyle(
              fontFamily: 'Acre',
              color: Color(0xFF9E9E9E),
            ),
          ),
        );
      }

      return ListView.builder(
        itemCount: state.filteredUsers.length,
        itemBuilder: (context, index) {
          final user = state.filteredUsers[index];
          return Column(
            children: [
              SwipeableUserRow(
                user: user,
                formattedDate: _formatDate(user.fechaIngresoEmpresa),
                initials: _getInitials(user.nombresCompletos),
                onToggleStatus: () {
                  context.read<UserManagementBloc>().add(
                        UserManagementStatusToggled(user.idUsuario),
                      );
                },
                onPermisos: () {
                  final repo = UserManagementRepositoryImpl();
                  Navigator.of(context).push<bool>(
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) => CreateUserBloc(
                          createUser: CreateUserUsecase(repo),
                          permissionsUsecase: GetAssignedPermissionsUsecase(repo),
                          permissionsUserId: user.idUsuario,
                          initialTab: CreateUserTab.permissions,
                        ),
                        child: CreateUserScreen(
                          mode: CreateUserScreenMode.managePermissions,
                          fixedTitleName: user.nombresCompletos,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const Divider(height: 1, thickness: 0.4, indent: 20, endIndent: 20),
            ],
          );
        },
      );
    }

    return const SizedBox.shrink();
  }
}

