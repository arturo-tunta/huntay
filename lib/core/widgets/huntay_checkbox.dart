import 'package:flutter/material.dart';

/// Checkbox personalizado del Sistema de Diseño de Huntay.
///
/// [StatelessWidget] puro — el estado lo gestiona el padre.
///
/// Tokens Figma:
/// - Tamaño visual: 18x18
/// - Corner radius: 3
/// - Desmarcado: borde negro 1.5px, fondo transparente.
/// - Marcado: fondo rojo `#E1251B`, checkmark blanco.
/// - Deshabilitado (`onChanged == null`): borde gris `#A4A4A4`.
class HuntayCheckbox extends StatelessWidget {
  const HuntayCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Define si el checkbox está marcado (`true`) o desmarcado (`false`).
  final bool value;

  /// Callback al presionar. Si es `null`, el widget se inhabilita.
  final ValueChanged<bool>? onChanged;

  static const _brandRed = Color(0xFFE1251B);
  static const _disabledColor = Color(0xFFA4A4A4);
  static const _size = 18.0;
  static const _radius = 3.0;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onChanged != null;

    final Color borderColor;
    if (!isEnabled) {
      borderColor = _disabledColor;
    } else {
      borderColor = value ? _brandRed : Colors.black;
    }

    final Color fillColor = value
        ? (isEnabled ? _brandRed : _disabledColor)
        : Colors.transparent;

    // Área de toque generosa (42x42) centrada sobre el checkbox visual (18x18).
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: isEnabled ? () => onChanged!(!value) : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(_radius),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: value
                ? const Icon(
                    Icons.check,
                    key: ValueKey(true),
                    color: Colors.white,
                    size: 13,
                  )
                : const SizedBox.shrink(key: ValueKey(false)),
          ),
        ),
      ),
    );
  }
}
