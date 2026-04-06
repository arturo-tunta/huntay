import 'package:flutter/material.dart';

/// Mensaje emergente (SnackBar) personalizado de Huntay.
///
/// Usa named constructors para cada variante y luego `.show(context)`.
///
/// ```dart
/// HuntaySnackbar.error(title: 'Error', description: 'Algo salió mal').show(context);
/// ```
///
/// Variantes:
/// - [HuntaySnackbar.error]   → `#D64545`
/// - [HuntaySnackbar.warning] → `#E6A23C`
/// - [HuntaySnackbar.success] → `#4E9A51`
/// - [HuntaySnackbar.info]    → `#2F6F7E`
/// - [HuntaySnackbar.neutral] → `#2B2118`
class HuntaySnackbar {
  // ── Named Constructors ──────────────────────────────────────────────

  /// Error: fondo `#D64545`.
  const HuntaySnackbar.error({
    required this.title,
    required this.description,
  }) : color = const Color(0xFFD64545);

  /// Advertencia: fondo `#E6A23C`.
  const HuntaySnackbar.warning({
    required this.title,
    required this.description,
  }) : color = const Color(0xFFE6A23C);

  /// Satisfactorio: fondo `#4E9A51`.
  const HuntaySnackbar.success({
    required this.title,
    required this.description,
  }) : color = const Color(0xFF4E9A51);

  /// Información: fondo `#2F6F7E`.
  const HuntaySnackbar.info({
    required this.title,
    required this.description,
  }) : color = const Color(0xFF2F6F7E);

  /// Neutro: fondo `#2B2118`.
  const HuntaySnackbar.neutral({
    required this.title,
    required this.description,
  }) : color = const Color(0xFF2B2118);

  /// Título del mensaje (Bold 16).
  final String title;

  /// Descripción del mensaje (Regular 14).
  final String description;

  /// Color de fondo del SnackBar.
  final Color color;

  /// Muestra el SnackBar ocultando cualquier mensaje anterior.
  void show(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Acre',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: const TextStyle(
                fontFamily: 'Acre',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
