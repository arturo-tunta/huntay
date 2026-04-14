import 'package:flutter/material.dart';

import '../theme/huntay_typography.dart';

/// Toggle de estado del Sistema de Diseño de Huntay.
///
/// [StatelessWidget] puro — el estado vive en el padre (Bloc/StatefulWidget).
///
/// Tokens Figma:
/// - Track: W 32 × H 20, corner radius 10
/// - Activo: fondo rojo `#E1251B`
/// - Inactivo: fondo gris `#BDBDBD`
/// - Thumb: blanco, circular
/// - Label: Acre Medium, color negro `#000000`
/// - Si [onChanged] es `null`, se muestra visualmente deshabilitado
class HuntaySwitch extends StatelessWidget {
  const HuntaySwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
  });

  /// Estado actual del toggle.
  final bool value;

  /// Callback al cambiar el estado. Si es `null`, el widget se inhabilita.
  final ValueChanged<bool>? onChanged;

  /// Etiqueta opcional a la izquierda del toggle (Acre Medium, negro).
  final String? label;

  // ── Tokens ───────────────────────────────────────────────────────
  static const _brandRed = Color(0xFFE1251B);
  static const _inactiveColor = Color(0xFFBDBDBD);
  static const _disabledColor = Color(0xFFE0E0E0);
  static const _trackW = 32.0;
  static const _trackH = 20.0;
  static const _thumbSize = 14.0;
  static const _thumbPadding = (_trackH - _thumbSize) / 2;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onChanged != null;

    final Color trackColor;
    if (!isEnabled) {
      trackColor = _disabledColor;
    } else {
      trackColor = value ? _brandRed : _inactiveColor;
    }

    final toggle = GestureDetector(
      onTap: isEnabled ? () => onChanged!(!value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: _trackW,
        height: _trackH,
        decoration: BoxDecoration(
          color: trackColor,
          borderRadius: BorderRadius.circular(_trackH / 2),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: _thumbPadding),
            child: Container(
              width: _thumbSize,
              height: _thumbSize,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (label == null) return toggle;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label!,
          style: TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontWeight: FontWeight.w500,
            fontSize: HuntayTypography.sizeBase,
            color: isEnabled ? Colors.black : _disabledColor,
          ),
        ),
        const SizedBox(width: 12),
        toggle,
      ],
    );
  }
}
