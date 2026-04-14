import 'package:flutter/material.dart';

import '../theme/huntay_typography.dart';

/// Botón reutilizable del Sistema de Diseño de Huntay.
///
/// Maneja todas las variantes (primario, secundario, custom) a través
/// de parámetros. Forma píldora (StadiumBorder), fuente Acre Medium 16.
///
/// Variantes visuales de la imagen de Figma:
/// - Primario: fondo rojo `#E1251B`, texto blanco.
/// - Secundario: fondo blanco, borde rojo `#E1251B`, texto negro.
/// - Custom: [backgroundColorOverride] + [textColorOverride].
class HuntayButton extends StatelessWidget {
  const HuntayButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.trailingIcon,
    this.leadingIcon,
    this.backgroundColorOverride,
    this.textColorOverride,
  });

  // ── Named Constructors ──────────────────────────────────────────────

  /// Botón primario: fondo rojo, texto blanco.
  const HuntayButton.primary({
    super.key,
    required this.text,
    required this.onPressed,
  })  : isPrimary = true,
        trailingIcon = null,
        leadingIcon = null,
        backgroundColorOverride = null,
        textColorOverride = null;

  /// Botón secundario: fondo blanco, borde rojo, texto negro.
  const HuntayButton.secondary({
    super.key,
    required this.text,
    required this.onPressed,
    this.leadingIcon,
    this.trailingIcon,
  })  : isPrimary = false,
        backgroundColorOverride = null,
        textColorOverride = null;

  /// Dropdown primario: rojo con chevron ▼.
  const HuntayButton.dropdown({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
  })  : trailingIcon = Icons.keyboard_arrow_down,
        leadingIcon = null,
        backgroundColorOverride = null,
        textColorOverride = null;

  /// Depositar: fondo negro con flecha ↓ a la izquierda.
  const HuntayButton.deposit({
    super.key,
    this.text = 'Depositar',
    required this.onPressed,
  })  : isPrimary = true,
        trailingIcon = null,
        leadingIcon = Icons.arrow_downward,
        backgroundColorOverride = Colors.black,
        textColorOverride = null;

  /// Retirar: secundario con flecha ↑ a la izquierda.
  const HuntayButton.withdraw({
    super.key,
    this.text = 'Retirar',
    required this.onPressed,
  })  : isPrimary = false,
        trailingIcon = null,
        leadingIcon = Icons.arrow_upward,
        backgroundColorOverride = null,
        textColorOverride = null;

  /// Texto visible del botón.
  final String text;

  /// Callback al presionar.
  final VoidCallback onPressed;

  /// Si es `true` → fondo rojo, texto blanco.
  /// Si es `false` → fondo blanco, borde rojo, texto negro.
  final bool isPrimary;

  /// Ícono a la derecha del texto (ej: dropdown chevron).
  final IconData? trailingIcon;

  /// Ícono a la izquierda del texto (ej: flechas depositar/retirar).
  final IconData? leadingIcon;

  /// Fuerza un color de fondo ignorando [isPrimary].
  final Color? backgroundColorOverride;

  /// Fuerza el color de texto e íconos (usar con [backgroundColorOverride]).
  final Color? textColorOverride;

  // ── Figma tokens ────────────────────────────────────────────────────
  static const _brandRed = Color(0xFFE1251B);

  @override
  Widget build(BuildContext context) {
    final Color bgColor;
    final Color fgColor;
    final BorderSide? side;

    if (backgroundColorOverride != null) {
      bgColor = backgroundColorOverride!;
      fgColor = textColorOverride ?? Colors.white;
      side = BorderSide.none;
    } else if (isPrimary) {
      bgColor = _brandRed;
      fgColor = Colors.white;
      side = BorderSide.none;
    } else {
      bgColor = Colors.white;
      fgColor = Colors.black;
      side = const BorderSide(color: _brandRed, width: 1);
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        elevation: 0,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: StadiumBorder(side: side),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 20, color: fgColor),
            const SizedBox(width: 8),
          ],
          Text(
            text,
            style: TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeBase,
              fontWeight: FontWeight.w500,
              color: fgColor,
            ),
          ),
          if (trailingIcon != null) ...[
            const SizedBox(width: 8),
            Icon(trailingIcon, size: 20, color: fgColor),
          ],
        ],
      ),
    );
  }
}
