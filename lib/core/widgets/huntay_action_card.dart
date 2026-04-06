import 'package:flutter/material.dart';

/// Tarjeta de acción navegable del Sistema de Diseño de Huntay.
///
/// Dos variantes:
/// - **Outline** (`isPrimary: false`): fondo blanco, borde rojo, textos oscuros.
/// - **Filled** (`isPrimary: true`): fondo rojo `#E1251B`, textos blancos.
///
/// Tokens Figma:
/// - Color rojo: `#E1251B`
/// - Corner radius: 30
/// - Título: Acre Medium 24
class HuntayActionCard extends StatelessWidget {
  const HuntayActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
  });

  // ── Named Constructors ──────────────────────────────────────────────

  /// Variante outline: fondo blanco, borde rojo, textos oscuros.
  const HuntayActionCard.outline({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  }) : isPrimary = false;

  /// Variante filled: fondo rojo `#E1251B`, textos blancos.
  const HuntayActionCard.filled({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  }) : isPrimary = true;

  /// Título principal (Acre Medium 24).
  final String title;

  /// Subtítulo descriptivo.
  final String subtitle;

  /// Ícono izquierdo (se recomienda un widget como `Icon` o `Image`).
  final Widget icon;

  /// Callback al presionar la tarjeta.
  final VoidCallback onTap;

  /// Si es `true`, fondo rojo con textos blancos.
  /// Si es `false`, fondo blanco con borde rojo y textos oscuros.
  final bool isPrimary;

  static const _brandRed = Color(0xFFE1251B);
  static const _radius = 30.0;

  @override
  Widget build(BuildContext context) {
    final foreground = isPrimary ? Colors.white : const Color(0xFF333333);
    final subtitleColor =
        isPrimary ? Colors.white.withValues(alpha: 0.85) : const Color(0xFFA4A4A4);

    return Material(
      color: isPrimary ? _brandRed : Colors.white,
      borderRadius: BorderRadius.circular(_radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            border: isPrimary
                ? null
                : Border.all(color: _brandRed, width: 1.5),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              icon,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Acre',
                        fontWeight: FontWeight.w500,
                        fontSize: 24,
                        color: foreground,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: 'Acre',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.arrow_forward,
                color: isPrimary ? Colors.white : _brandRed,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
