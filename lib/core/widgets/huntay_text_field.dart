import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/huntay_typography.dart';

/// Campo de texto reutilizable del Sistema de Diseño de Huntay.
///
/// Soporta todas las variantes de Figma: texto libre, contraseñas,
/// selectores de fecha, dropdowns, búsqueda, montos en bold,
/// campos multilínea y adjuntos.
///
/// Tokens Figma:
/// - Stroke: `#E1251B`, weight 1, inside
/// - Fill: `#FFFFFF` 100%
/// - Corner radius: 6
/// - Shadow (solo focused): blur 4, spread 1, `#E1251B` al 30%
/// - Fuente: Acre Medium 16, color hint/íconos `#A4A4A4`
class HuntayTextField extends StatefulWidget {
  const HuntayTextField({
    super.key,
    this.hintText,
    this.initialValue,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.onTap,
    this.isPassword = false,
    this.readOnly = false,
    this.enabled = true,
    this.keyboardType,
    this.maxLines = 1,
    this.isBoldText = false,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.textInputAction,
    this.inputFormatters,
    this.focusNode,
    this.errorText,
  });

  // ── Named Constructors ──────────────────────────────────────────────

  /// Input de correo electrónico.
  /// Prefijo: ícono de email. Teclado: email.
  const HuntayTextField.email({
    super.key,
    this.hintText = 'Correo electrónico',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.focusNode,
    this.errorText,
    this.enabled = true,
  })  : prefixIcon = Icons.email_outlined,
        suffixIcon = null,
        onSuffixTap = null,
        onTap = null,
        isPassword = false,
        readOnly = false,
        keyboardType = TextInputType.emailAddress,
        textInputAction = TextInputAction.next,
        maxLines = 1,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null;

  /// Input de contraseña con toggle de visibilidad y flecha de acción.
  /// Prefijo: ícono de ojo. Sufijo: flecha roja.
  const HuntayTextField.password({
    super.key,
    this.hintText = 'Contraseña',
    this.controller,
    this.onSuffixTap,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.focusNode,
    this.errorText,
    this.enabled = true,
  })  : prefixIcon = Icons.visibility_outlined,
        suffixIcon = Icons.arrow_forward,
        onTap = null,
        isPassword = true,
        readOnly = false,
        keyboardType = null,
        textInputAction = TextInputAction.done,
        maxLines = 1,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null;

  /// Área de texto multilínea (observaciones, detalles).
  /// Prefijo: ícono de chat. maxLines por defecto 4.
  const HuntayTextField.textarea({
    super.key,
    this.hintText = 'Detalle u observación',
    this.controller,
    this.maxLines = 4,
    this.onChanged,
    this.validator,
    this.focusNode,
    this.errorText,
    this.enabled = true,
  })  : prefixIcon = Icons.chat_bubble_outline,
        suffixIcon = null,
        onSuffixTap = null,
        onTap = null,
        isPassword = false,
        readOnly = false,
        keyboardType = TextInputType.multiline,
        textInputAction = TextInputAction.newline,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null,
        onSubmitted = null;

  /// Adjuntar archivo (comprobante, PDF, doc. de identidad).
  /// Sufijo: ícono de clip rojo. readOnly: true.
  const HuntayTextField.attachment({
    super.key,
    this.hintText = 'Seleccione el comprobante de pago',
    this.onSuffixTap,
    this.onTap,
    this.focusNode,
    this.errorText,
    this.enabled = true,
  })  : prefixIcon = null,
        suffixIcon = Icons.attach_file,
        controller = null,
        isPassword = false,
        readOnly = true,
        keyboardType = null,
        textInputAction = null,
        maxLines = 1,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null,
        onChanged = null,
        onSubmitted = null,
        validator = null;

  /// Selector de fecha con ícono de calendario.
  /// Sufijo: calendario rojo. readOnly: true.
  const HuntayTextField.datePicker({
    super.key,
    this.hintText = 'Fecha',
    required this.onTap,
    this.controller,
    this.prefixIcon,
    this.focusNode,
    this.errorText,
    this.enabled = true,
    this.validator,
  })  : suffixIcon = Icons.calendar_today_outlined,
        onSuffixTap = null,
        isPassword = false,
        readOnly = true,
        keyboardType = null,
        textInputAction = null,
        maxLines = 1,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null,
        onChanged = null,
        onSubmitted = null;

  /// Buscador con lupa roja.
  /// Sufijo: ícono de búsqueda.
  const HuntayTextField.search({
    super.key,
    this.hintText = 'Ingrese un nombre y seleccione',
    this.controller,
    this.onSuffixTap,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.focusNode,
    this.errorText,
    this.readOnly = false,
    this.onTap,
    this.enabled = true,
  })  : prefixIcon = null,
        suffixIcon = Icons.search,
        isPassword = false,
        keyboardType = null,
        textInputAction = TextInputAction.search,
        maxLines = 1,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null;

  /// Dropdown / selector con chevron.
  /// Sufijo: flecha abajo. readOnly: true.
  const HuntayTextField.dropdown({
    super.key,
    this.hintText,
    required this.onTap,
    this.prefixIcon,
    this.controller,
    this.focusNode,
    this.errorText,
    this.enabled = true,
    this.validator,
  })  : suffixIcon = Icons.keyboard_arrow_down,
        onSuffixTap = null,
        isPassword = false,
        readOnly = true,
        keyboardType = null,
        textInputAction = null,
        maxLines = 1,
        isBoldText = false,
        initialValue = null,
        inputFormatters = null,
        onChanged = null,
        onSubmitted = null;

  /// Monto numérico estándar.
  /// Prefijo: ícono de candado. Teclado: numérico.
  const HuntayTextField.amount({
    super.key,
    this.hintText = 'Monto',
    this.controller,
    this.prefixIcon = Icons.lock_outline,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.focusNode,
    this.errorText,
    this.enabled = true,
    this.initialValue,
  })  : suffixIcon = null,
        onSuffixTap = null,
        onTap = null,
        isPassword = false,
        readOnly = false,
        keyboardType = TextInputType.number,
        textInputAction = null,
        maxLines = 1,
        isBoldText = false,
        inputFormatters = null;

  /// Monto numérico en negrita (valor precargado).
  /// Prefijo: ícono de candado. Teclado: numérico. Texto: bold.
  const HuntayTextField.boldAmount({
    super.key,
    this.hintText,
    this.initialValue = '0',
    this.controller,
    this.prefixIcon = Icons.lock_outline,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.focusNode,
    this.errorText,
    this.enabled = true,
  })  : suffixIcon = null,
        onSuffixTap = null,
        onTap = null,
        isPassword = false,
        readOnly = false,
        keyboardType = TextInputType.number,
        textInputAction = null,
        maxLines = 1,
        isBoldText = true,
        inputFormatters = null;

  /// Texto de sugerencia.
  final String? hintText;

  /// Valor inicial precargado (ej: "500").
  final String? initialValue;

  /// Controlador del campo de texto.
  final TextEditingController? controller;

  /// Ícono izquierdo en gris `#A4A4A4`.
  final IconData? prefixIcon;

  /// Ícono derecho en rojo `#E1251B` clickeable.
  final IconData? suffixIcon;

  /// Callback al presionar el ícono derecho.
  final VoidCallback? onSuffixTap;

  /// Callback al presionar todo el campo (útil para date pickers / dropdowns).
  final VoidCallback? onTap;

  /// Si es `true`, oculta el texto ingresado.
  final bool isPassword;

  /// Si es `true`, el campo no acepta escritura directa.
  final bool readOnly;

  /// Habilita o deshabilita el campo.
  final bool enabled;

  /// Tipo de teclado.
  final TextInputType? keyboardType;

  /// Líneas máximas (> 1 para áreas de texto como "Detalle u observación").
  final int maxLines;

  /// Si es `true`, el texto ingresado se muestra en bold (ej: montos "500").
  final bool isBoldText;

  /// Callback al cambiar el valor.
  final ValueChanged<String>? onChanged;

  /// Callback al presionar "Enter" / "Done".
  final ValueChanged<String>? onSubmitted;

  /// Función de validación para formularios.
  final String? Function(String?)? validator;

  /// Acción del botón del teclado.
  final TextInputAction? textInputAction;

  /// Formateadores de entrada.
  final List<TextInputFormatter>? inputFormatters;

  /// Nodo de foco externo. Si no se provee, se crea uno interno.
  final FocusNode? focusNode;

  /// Mensaje de error.
  final String? errorText;

  // ── Figma tokens ────────────────────────────────────────────────────
  static const strokeColor = Color(0xFFE1251B);
  static const hintIconColor = Color(0xFFA4A4A4);
  static const radius = 6.0;

  @override
  State<HuntayTextField> createState() => _HuntayTextFieldState();
}

class _HuntayTextFieldState extends State<HuntayTextField> {
  late final FocusNode _focusNode;
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    // Solo disponer si lo creamos nosotros.
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() => _hasFocus = _focusNode.hasFocus);
  }

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(
      Radius.circular(HuntayTextField.radius),
    );

    const normalBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: HuntayTextField.strokeColor,
        width: 1,
      ),
    );

    const focusedBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: HuntayTextField.strokeColor,
        width: 1,
      ),
    );

    const errorBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: HuntayTextField.strokeColor,
        width: 1,
      ),
    );

    const focusedErrorBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: HuntayTextField.strokeColor,
        width: 1,
      ),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: _hasFocus
            ? [
                BoxShadow(
                  color: HuntayTextField.strokeColor.withValues(alpha: 0.30),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ]
            : [],
      ),
      child: TextFormField(
        controller: widget.controller,
        initialValue: widget.controller == null ? widget.initialValue : null,
        obscureText: widget.isPassword,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        inputFormatters: widget.inputFormatters,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        onTap: widget.onTap,
        validator: widget.validator,
        focusNode: _focusNode,
        style: TextStyle(
          fontFamily: HuntayTypography.fontFamily,
          fontSize: HuntayTypography.sizeBase,
          fontWeight: widget.isBoldText ? FontWeight.bold : FontWeight.w500,
          color: const Color(0xFF212121),
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          errorText: widget.errorText,
          hintStyle: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            color: HuntayTextField.hintIconColor,
            fontSize: HuntayTypography.sizeBase,
            fontWeight: FontWeight.w500,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: normalBorder,
          enabledBorder: normalBorder,
          focusedBorder: focusedBorder,
          errorBorder: errorBorder,
          focusedErrorBorder: focusedErrorBorder,
          prefixIcon: widget.prefixIcon != null
              ? Icon(
                  widget.prefixIcon,
                  color: HuntayTextField.hintIconColor,
                  size: 22,
                )
              : null,
          suffixIcon: widget.suffixIcon != null
              ? IconButton(
                  icon: Icon(
                    widget.suffixIcon,
                    color: HuntayTextField.strokeColor,
                    size: 22,
                  ),
                  onPressed: widget.onSuffixTap,
                  splashRadius: 20,
                )
              : null,
        ),
      ),
    );
  }
}

