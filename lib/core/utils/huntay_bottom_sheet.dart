import 'package:flutter/material.dart';

/// Modelo de ítem con avatar de iniciales para listas del BottomSheet.
class HuntaySheetItem {
  const HuntaySheetItem({
    required this.code,
    required this.label,
    this.trailing,
  });

  /// Abreviatura de 2 letras (ej: "EF", "PQ").
  final String code;

  /// Etiqueta del ítem.
  final String label;

  /// Widget opcional al final de la fila.
  final Widget? trailing;
}

/// Sistema de BottomSheets personalizados de Huntay.
///
/// Uso genérico:
/// ```dart
/// HuntayBottomSheet.show(context,
///   title: 'Mi título',
///   body: MiWidgetPersonalizado(),
/// );
/// ```
///
/// Variantes de conveniencia:
/// - [showSimpleList] → lista solo texto (períodos, etc.)
/// - [showAvatarList] → lista con chip de iniciales (formas de pago, tipos doc.)
abstract final class HuntayBottomSheet {
  // ── Tokens Figma ─────────────────────────────────────────────────
  static const _itemSize = 16.0;
  static const _labelColor = Color(0xFF333333);
  static const _dividerColor = Color(0xFFEEEEEE);

  // ── Shell base ────────────────────────────────────────────────────

  /// Muestra el BottomSheet con cualquier [body] personalizado.
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget body,
    bool isDismissible = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _HuntaySheetShell(title: title, body: body),
    );
  }

  // ── Variante: lista simple ─────────────────────────────────────

  /// Lista de strings simples (ej: períodos, meses).
  ///
  /// Retorna el ítem seleccionado o `null` si se cierra sin seleccionar.
  static Future<String?> showSimpleList(
    BuildContext context, {
    required String title,
    required List<String> items,
  }) {
    return show<String>(
      context,
      title: title,
      body: ListView.separated(
        shrinkWrap: true,
        itemCount: items.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: _dividerColor),
        itemBuilder: (ctx, i) => ListTile(
          onTap: () => Navigator.of(ctx).pop(items[i]),
          title: Text(
            items[i],
            style: const TextStyle(
              fontFamily: 'Acre',
              fontWeight: FontWeight.w500,
              fontSize: _itemSize,
              color: _labelColor,
            ),
          ),
        ),
      ),
    );
  }

  // ── Variante: lista con avatar de iniciales ────────────────────

  /// Lista de ítems con chip de iniciales a la izquierda.
  ///
  /// Retorna el [HuntaySheetItem] seleccionado o `null`.
  static Future<HuntaySheetItem?> showAvatarList(
    BuildContext context, {
    required String title,
    required List<HuntaySheetItem> items,
  }) {
    return show<HuntaySheetItem>(
      context,
      title: title,
      body: ListView.separated(
        shrinkWrap: true,
        itemCount: items.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: _dividerColor),
        itemBuilder: (ctx, i) {
          final item = items[i];
          return ListTile(
            onTap: () => Navigator.of(ctx).pop(item),
            leading: _AvatarChip(code: item.code),
            title: Text(
              item.label,
              style: const TextStyle(
                fontFamily: 'Acre',
                fontWeight: FontWeight.w500,
                fontSize: _itemSize,
                color: _labelColor,
              ),
            ),
            trailing: item.trailing,
          );
        },
      ),
    );
  }

  // ── Helpers internos (reservados para extensiones futuras) ────────
}

// ── Shell visual ───────────────────────────────────────────────────

class _HuntaySheetShell extends StatelessWidget {
  const _HuntaySheetShell({required this.title, required this.body});

  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final maxBodyHeight = MediaQuery.of(context).size.height * 0.65;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFDDDDDD),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Acre',
              fontWeight: FontWeight.w500,
              fontSize: 22,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxBodyHeight),
            child: body,
          ),
        ],
      ),
    );
  }
}

// ── Chip de iniciales ─────────────────────────────────────────────

class _AvatarChip extends StatelessWidget {
  const _AvatarChip({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        code.toUpperCase(),
        style: const TextStyle(
          fontFamily: 'Acre',
          fontWeight: FontWeight.w500,
          fontSize: 11,
          color: Color(0xFF555555),
        ),
      ),
    );
  }
}
