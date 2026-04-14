import 'package:flutter/material.dart';
import '../../../features/auth/domain/entities/user_entity.dart';

import '../theme/huntay_typography.dart';

class SwipeableUserRow extends StatefulWidget {
  const SwipeableUserRow({
    super.key,
    required this.user,
    required this.formattedDate,
    required this.initials,
    required this.onToggleStatus,
    required this.onPermisos,
  });

  final UserEntity user;
  final String formattedDate;
  final String initials;
  final VoidCallback onToggleStatus;
  final VoidCallback onPermisos;

  @override
  State<SwipeableUserRow> createState() => _SwipeableUserRowState();
}

class _SwipeableUserRowState extends State<SwipeableUserRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  bool _isOpen = false;

  // Ancho reservado para los botones de acción
  static const double _buttonsWidth = 170.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-_buttonsWidth, 0), // desplazamiento en píxeles lógicos
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_isOpen) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() => _isOpen = !_isOpen);
  }

  void _close() {
    if (_isOpen) {
      _controller.reverse();
      setState(() => _isOpen = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.user.estadoUsuarioActivo;
    final rol =
        widget.user.roles.isNotEmpty ? widget.user.roles.first : '—';

    return ClipRect(
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity == null) return;
          if (details.primaryVelocity! < -200) {
            if (!_isOpen) _toggle();
          } else if (details.primaryVelocity! > 200) {
            if (_isOpen) _toggle();
          }
        },
        child: Stack(
          children: [
            // ── Botones de fondo ──────────────────────────────────
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: _buttonsWidth,
                  child: _ActionButtons(
                    isActive: isActive,
                    onPermisos: () {
                      _close();
                      widget.onPermisos();
                    },
                    onToggle: () {
                      _close();
                      widget.onToggleStatus();
                    },
                  ),
                ),
              ),
            ),

            // ── Fila principal deslizable ─────────────────────────
            AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) => Transform.translate(
                offset: _slideAnimation.value,
                child: child,
              ),
              child: GestureDetector(
                onTap: _isOpen ? _close : null,
                child: Container(
                  color: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Avatar
                      _AvatarWidget(initials: widget.initials),
                      const SizedBox(width: 8),

                      // Nombre
                      Expanded(
                        flex: 5,
                        child: Text(
                          widget.user.nombresCompletos,
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w500,
                            color: isActive
                                ? const Color(0xFF212121)
                                : const Color(0xFFE1251B),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4),

                      // Rol con barra de color
                      Expanded(
                        flex: 4,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 3,
                              height: 18,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? const Color(0xFF4CAF50)
                                    : const Color(0xFFEF9A9A),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                rol,
                                style: const TextStyle(
                                  fontFamily: HuntayTypography.fontFamily,
                                  fontSize: HuntayTypography.sizeBase,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF333333),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Fecha
                      Expanded(
                        flex: 4,
                        child: Text(
                          widget.formattedDate,
                          style: const TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            color: Color(0xFF757575),
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Widget: Avatar ───────────────────────────────────────────────────────────

class _AvatarWidget extends StatelessWidget {
  const _AvatarWidget({required this.initials});
  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: Color(0xFF9E9E9E),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// ── Widget: Botones de acción ────────────────────────────────────────────────

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({
    required this.isActive,
    required this.onPermisos,
    required this.onToggle,
  });

  final bool isActive;
  final VoidCallback onPermisos;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Botón Permisos
        _ActionButton(
          icon: Icons.shield_outlined,
          label: 'Permisos',
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF555555),
          borderColor: const Color(0xFFBDBDBD),
          onPressed: onPermisos,
        ),
        const SizedBox(width: 6),

        // Botón Inactivar / Reactivar
        isActive
            ? _ActionButton(
                icon: Icons.person_off_outlined,
                label: 'Inactivar',
                backgroundColor: const Color(0xFFFFCDD2),
                foregroundColor: const Color(0xFFE53935),
                onPressed: onToggle,
              )
            : _ActionButton(
                icon: Icons.sync,
                label: 'Reactivar',
                backgroundColor: const Color(0xFFC8E6C9),
                foregroundColor: const Color(0xFF2E7D32),
                onPressed: onToggle,
              ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onPressed,
    this.borderColor,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onPressed;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 0.8)
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: foregroundColor),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                fontWeight: FontWeight.w500,
                color: foregroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}