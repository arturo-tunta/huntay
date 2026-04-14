import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/huntay_bottom_sheet.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/user_permission_node.dart';
import '../bloc/create_user_bloc.dart';
import '../bloc/create_user_event.dart';
import '../bloc/create_user_state.dart';

enum CreateUserScreenMode { create, managePermissions }

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({
    super.key,
    this.mode = CreateUserScreenMode.create,
    this.fixedTitleName,
  });

  final CreateUserScreenMode mode;
  final String? fixedTitleName;

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _joinDateController = TextEditingController();
  final _documentController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _birthDateController.dispose();
    _joinDateController.dispose();
    _documentController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({
    required bool isBirthDate,
    required DateTime? initialDate,
  }) async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: DateTime(1950),
      lastDate: DateTime(now.year + 10),
    );
    if (selected == null || !mounted) return;

    if (isBirthDate) {
      _birthDateController.text = _formatDate(selected);
      context.read<CreateUserBloc>().add(CreateUserBirthDateChanged(selected));
      return;
    }

    _joinDateController.text = _formatDate(selected);
    context.read<CreateUserBloc>().add(CreateUserJoinDateChanged(selected));
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  String _formatShortDate(DateTime date) {
    const days = ['Lun', 'Mar', 'Mie', 'Jue', 'Vie', 'Sab', 'Dom'];
    const months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]} ${date.year.toString().substring(2)}';
  }

  Future<void> _showStoreSelector(CreateUserState state) async {
    final labels = state.availableStores
        .map((store) => store.nombreAlmacenSucursal)
        .toList();
    final selected = await HuntayBottomSheet.showSimpleList(
      context,
      title: 'Seleccionar tienda',
      items: labels,
    );
    if (selected == null || !mounted) return;

    final store = state.availableStores.firstWhere(
      (item) => item.nombreAlmacenSucursal == selected,
    );
    context.read<CreateUserBloc>().add(
          CreateUserStoreSelected(store.idAlmacenSucursal),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateUserBloc, CreateUserState>(
      listener: (context, state) {
        if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
          HuntaySnackbar.error(
            title: 'No se pudo crear el usuario',
            description: state.errorMessage!,
          ).show(context);
          context.read<CreateUserBloc>().add(const CreateUserFeedbackCleared());
        }

        if (state.isSuccess) {
          Navigator.of(context).pop(true);
        }

        if (widget.mode == CreateUserScreenMode.managePermissions &&
            state.permissionsSaved) {
          HuntaySnackbar.success(
            title: 'Permisos actualizados',
            description: 'Los permisos se guardaron correctamente.',
          ).show(context);
          context.read<CreateUserBloc>().add(const CreateUserFeedbackCleared());
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        final fullName = (widget.fixedTitleName != null &&
                widget.fixedTitleName!.trim().isNotEmpty)
            ? widget.fixedTitleName!.trim()
            : (state.fullName.trim().isEmpty
                ? 'Nuevo usuario'
                : state.fullName.trim());

        final titlePrefix = widget.mode == CreateUserScreenMode.managePermissions
            ? 'Gestionar permisos'
            : 'Crear';

        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFFE1251B),
                        ),
                        onPressed: state.isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Text(
                          '$titlePrefix / $fullName',
                          style: const TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeHeadline,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF212121),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Color(0xFF333333),
                        ),
                        onPressed: state.isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Row(
                    children: [
                      _TabItem(
                        label: 'Seguridad',
                        isSelected: state.activeTab == CreateUserTab.security,
                        onTap: widget.mode == CreateUserScreenMode.managePermissions
                            ? () => HuntaySnackbar.info(
                                  title: 'Solo permisos',
                                  description:
                                      'Esta vista esta enfocada en gestionar permisos.',
                                ).show(context)
                            : () => context.read<CreateUserBloc>().add(
                                  const CreateUserTabChanged(
                                    CreateUserTab.security,
                                  ),
                                ),
                      ),
                      _TabItem(
                        label: 'Asignacion de permisos',
                        isSelected: state.activeTab == CreateUserTab.permissions,
                        onTap: () => context.read<CreateUserBloc>().add(
                              const CreateUserTabChanged(
                                CreateUserTab.permissions,
                              ),
                            ),
                      ),
                      _TabItem(
                        label: 'Tiendas asignadas',
                        isSelected: state.activeTab == CreateUserTab.stores,
                        onTap: widget.mode == CreateUserScreenMode.managePermissions
                            ? () => HuntaySnackbar.info(
                                  title: 'Solo permisos',
                                  description:
                                      'Esta vista esta enfocada en gestionar permisos.',
                                ).show(context)
                            : () => context.read<CreateUserBloc>().add(
                                  const CreateUserTabChanged(CreateUserTab.stores),
                                ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 12, thickness: 0.7),
                Expanded(
                  child: _buildTabBody(state),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabBody(CreateUserState state) {
    if (widget.mode == CreateUserScreenMode.managePermissions) {
      return _buildPermissionsTab(state);
    }

    if (state.activeTab == CreateUserTab.permissions) {
      return _buildPermissionsTab(state);
    }

    if (state.activeTab == CreateUserTab.stores) {
      return _buildStoresTab(state);
    }

    return _buildSecurityTab(state);
  }

  Widget _buildSecurityTab(CreateUserState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
      child: Column(
        children: [
          HuntayTextField(
            hintText: 'Usuario',
            controller: _usernameController,
            prefixIcon: Icons.person_outline,
            enabled: !state.isSubmitting,
            errorText: state.usernameError,
            onChanged: (value) =>
                context.read<CreateUserBloc>().add(CreateUserUsernameChanged(value)),
          ),
          const SizedBox(height: 14),
          HuntayTextField(
            hintText: 'Contrasena',
            controller: _passwordController,
            prefixIcon: Icons.visibility_outlined,
            isPassword: true,
            enabled: !state.isSubmitting,
            errorText: state.passwordError,
            onChanged: (value) =>
                context.read<CreateUserBloc>().add(CreateUserPasswordChanged(value)),
          ),
          const SizedBox(height: 14),
          HuntayTextField(
            hintText: 'Nombres y Apellidos',
            controller: _fullNameController,
            prefixIcon: Icons.badge_outlined,
            enabled: !state.isSubmitting,
            errorText: state.fullNameError,
            onChanged: (value) =>
                context.read<CreateUserBloc>().add(CreateUserFullNameChanged(value)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: HuntayTextField.email(
                  hintText: 'Correo',
                  controller: _emailController,
                  enabled: !state.isSubmitting,
                  errorText: state.emailError,
                  onChanged: (value) =>
                      context.read<CreateUserBloc>().add(CreateUserEmailChanged(value)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HuntayTextField.datePicker(
                  hintText: 'Fecha de nacimiento',
                  controller: _birthDateController,
                  prefixIcon: Icons.calendar_today_outlined,
                  enabled: !state.isSubmitting,
                  errorText: state.birthDateError,
                  onTap: () => _pickDate(
                    isBirthDate: true,
                    initialDate: state.birthDate,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: HuntayTextField.datePicker(
                  hintText: 'Fecha de ingreso',
                  controller: _joinDateController,
                  prefixIcon: Icons.calendar_today_outlined,
                  enabled: !state.isSubmitting,
                  errorText: state.joinDateError,
                  onTap: () => _pickDate(
                    isBirthDate: false,
                    initialDate: state.joinDate,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HuntayTextField(
                  hintText: 'Doc. de identidad',
                  controller: _documentController,
                  prefixIcon: Icons.badge_outlined,
                  suffixIcon: Icons.attach_file,
                  enabled: !state.isSubmitting,
                  errorText: state.documentIdError,
                  onChanged: (value) => context
                      .read<CreateUserBloc>()
                      .add(CreateUserDocumentChanged(value)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Align(
            alignment: Alignment.centerRight,
            child: HuntaySwitch(
              value: state.isActive,
              label: 'Estado del usuario',
              onChanged: state.isSubmitting
                  ? null
                  : (value) => context
                      .read<CreateUserBloc>()
                      .add(CreateUserStatusChanged(value)),
            ),
          ),
          const SizedBox(height: 52),
          _buildSubmitSection(state),
        ],
      ),
    );
  }

  Widget _buildPermissionsTab(CreateUserState state) {
    if (state.isLoadingPermissions) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE1251B),
          strokeWidth: 2.5,
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 10, 22, 16),
            children: [
              const Text(
                'Permisos',
                style: TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF616161),
                ),
              ),
              const SizedBox(height: 8),
              ...state.permissionTree.map((node) => _buildPermissionNode(state, node)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildSubmitSection(state),
        ),
      ],
    );
  }

  Widget _buildPermissionNode(CreateUserState state, UserPermissionNode node) {
    final selected = state.selectedPermissionIds.contains(node.id);

    if (!node.hasChildren) {
      return HuntayCheckboxTile(
        label: node.label,
        value: selected,
        onChanged: state.isSubmitting
            ? null
            : (value) => context.read<CreateUserBloc>().add(
                  CreateUserPermissionParentToggled(
                    permissionId: node.id,
                    value: value,
                  ),
                ),
      );
    }

    return Column(
      children: [
        HuntayCheckboxTile(
          label: node.label,
          value: selected,
          onChanged: state.isSubmitting
              ? null
              : (value) => context.read<CreateUserBloc>().add(
                    CreateUserPermissionParentToggled(
                      permissionId: node.id,
                      value: value,
                    ),
                  ),
        ),
        ...node.children.map(
          (child) => Padding(
            padding: const EdgeInsets.only(left: 36, right: 8, top: 2, bottom: 2),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    child.label,
                    style: const TextStyle(
                      fontFamily: HuntayTypography.fontFamily,
                      fontSize: HuntayTypography.sizeBase,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFA4A4A4),
                    ),
                  ),
                ),
                HuntayCheckbox(
                  value: state.selectedPermissionIds.contains(child.id),
                  onChanged: state.isSubmitting
                      ? null
                      : (value) => context.read<CreateUserBloc>().add(
                            CreateUserPermissionChildToggled(
                              permissionId: child.id,
                              value: value,
                            ),
                          ),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, thickness: 0.5, color: Color(0xFFE0E0E0)),
      ],
    );
  }

  Widget _buildSubmitSection(CreateUserState state) {
    if (state.isSubmitting) {
      return const CircularProgressIndicator(
        color: Color(0xFFE1251B),
        strokeWidth: 2.5,
      );
    }

    return SizedBox(
      width: 220,
      child: HuntayButton.primary(
        text: widget.mode == CreateUserScreenMode.managePermissions
            ? 'Guardar permisos'
            : 'Guardar',
        onPressed: () => context.read<CreateUserBloc>().add(
              widget.mode == CreateUserScreenMode.managePermissions
                  ? const CreateUserPermissionsSaveRequested()
                  : const CreateUserSubmitted(),
            ),
      ),
    );
  }

  Widget _buildStoresTab(CreateUserState state) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
          child: Row(
            children: [
              Expanded(
                child: HuntayTextField.dropdown(
                  hintText: state.selectedStoreName ?? 'Seleccione la tienda',
                  prefixIcon: Icons.warehouse_outlined,
                  enabled: !state.isSubmitting,
                  onTap: () => _showStoreSelector(state),
                ),
              ),
              const SizedBox(width: 14),
              InkWell(
                onTap: state.isSubmitting
                    ? null
                    : () => context
                        .read<CreateUserBloc>()
                        .add(const CreateUserStoreAssigned()),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  child: Row(
                    children: [
                      Icon(Icons.add, size: 28, color: Color(0xFF333333)),
                      SizedBox(width: 4),
                      Text(
                        'Asignar',
                        style: TextStyle(
                          fontFamily: HuntayTypography.fontFamily,
                          fontSize: HuntayTypography.sizeBase,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF333333),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          child: Divider(
            color: Color(0xFFE27F7A),
            thickness: 0.7,
            height: 1,
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            itemCount: state.assignedStores.length,
            itemBuilder: (context, index) {
              final assigned = state.assignedStores[index];
              return _AssignedStoreRow(
                dateLabel: _formatShortDate(assigned.fechaAsignacion),
                storeName: assigned.nombreAlmacenSucursal,
                isActive: assigned.estadoAsignacionActiva,
                onChanged: state.isSubmitting
                    ? null
                    : (value) => context.read<CreateUserBloc>().add(
                          CreateUserStoreAssignmentToggled(
                            storeId: assigned.idAlmacenSucursal,
                            value: value,
                          ),
                        ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildSubmitSection(state),
        ),
      ],
    );
  }
}

class _AssignedStoreRow extends StatelessWidget {
  const _AssignedStoreRow({
    required this.dateLabel,
    required this.storeName,
    required this.isActive,
    required this.onChanged,
  });

  final String dateLabel;
  final String storeName;
  final bool isActive;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              dateLabel,
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                fontWeight: FontWeight.w400,
                color: Color(0xFF616161),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              storeName,
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                fontWeight: FontWeight.w400,
                color: Color(0xFF616161),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Estado',
                  style: TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeBase,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(width: 8),
                HuntaySwitch(
                  value: isActive,
                  onChanged: onChanged,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? const Color(0xFFE1251B) : const Color(0xFF616161);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeBase,
                  fontWeight: FontWeight.w400,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 1.3,
                color: isSelected ? const Color(0xFFE1251B) : Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

