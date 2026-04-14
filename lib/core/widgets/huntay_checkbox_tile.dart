import 'package:flutter/material.dart';

import '../theme/huntay_typography.dart';
import 'huntay_checkbox.dart';

/// Fila de permiso con ícono, label y [HuntayCheckbox].
///
/// La fila completa es tappable — al presionar cualquier parte
/// se invoca el mismo [onChanged] que el checkbox interno.
///
/// Tokens Figma:
/// - Fuente: Acre Medium 16, color `#333333`
/// - Ícono izquierdo: `#A4A4A4`, tamaño 22
/// - Separador inferior opcional
class HuntayCheckboxTile extends StatelessWidget {
  const HuntayCheckboxTile({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.icon = Icons.article_outlined,
    this.showDivider = true,
  });

  /// Texto del permiso/ítem.
  final String label;

  /// Estado del checkbox.
  final bool value;

  /// Callback al cambiar el estado. Si es `null`, la fila se deshabilita.
  final ValueChanged<bool>? onChanged;

  /// Ícono izquierdo (por defecto: documento).
  final IconData icon;

  /// Si es `true`, muestra un [Divider] al final de la fila.
  final bool showDivider;

  static const _labelColor = Color(0xFF333333);
  static const _iconColor = Color(0xFFA4A4A4);

  @override
  Widget build(BuildContext context) {
    final isEnabled = onChanged != null;

    return InkWell(
      onTap: isEnabled ? () => onChanged!(!value) : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              children: [
                Icon(icon, size: 22, color: _iconColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                      fontWeight: FontWeight.w500,
                        fontSize: HuntayTypography.sizeBase,
                      color: isEnabled ? _labelColor : _iconColor,
                    ),
                  ),
                ),
                HuntayCheckbox(value: value, onChanged: onChanged),
              ],
            ),
          ),
          if (showDivider)
            const Divider(height: 1, thickness: 0.5, color: Color(0xFFE0E0E0)),
        ],
      ),
    );
  }
}
