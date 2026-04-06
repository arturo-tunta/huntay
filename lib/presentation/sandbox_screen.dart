import 'package:flutter/material.dart';

import '../core/utils/huntay_snackbars.dart';
import '../core/widgets/widgets.dart';

class SandboxScreen extends StatelessWidget {
  const SandboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Sandbox')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Sección: HuntayTextField ──────────────────────────────
            Text(
              'HuntayTextField',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),

            // ── .password() ─────────────────────────────────────────
            HuntayTextField.password(
              hintText: 'Nueva contraseña',
              onSuffixTap: () => _showSnackBar(context, 'Flecha presionada'),
            ),
            const SizedBox(height: 12),
            HuntayTextField.password(
              hintText: 'Repetir nueva contraseña',
              onSuffixTap: () => _showSnackBar(context, 'Flecha presionada'),
            ),
            const SizedBox(height: 16),

            // ── Default + .email() ──────────────────────────────────
            Row(
              children: [
                const Expanded(
                  child: HuntayTextField(
                    hintText: 'Usuario',
                    prefixIcon: Icons.person_outline,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: HuntayTextField(
                    hintText: 'Contraseña',
                    prefixIcon: Icons.visibility_outlined,
                    isPassword: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: HuntayTextField.email(hintText: 'Correo'),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: HuntayTextField(
                    hintText: 'Fecha de nacimiento',
                    prefixIcon: Icons.calendar_today_outlined,
                    readOnly: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: HuntayTextField(
                    hintText: 'Fecha de ingreso',
                    prefixIcon: Icons.calendar_today_outlined,
                    readOnly: true,
                    onTap: () => _showSnackBar(context, 'Abrir date picker'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HuntayTextField.attachment(
                    hintText: 'Doc. de identidad',
                    onSuffixTap: () => _showSnackBar(context, 'Adjuntar'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ── .textarea() ─────────────────────────────────────────
            const HuntayTextField.textarea(),
            const SizedBox(height: 12),

            // ── .attachment() ───────────────────────────────────────
            HuntayTextField.attachment(
              onTap: () => _showSnackBar(context, 'Seleccionar archivo'),
              onSuffixTap: () => _showSnackBar(context, 'Adjuntar archivo'),
            ),
            const SizedBox(height: 16),

            // ── .search() ──────────────────────────────────────────
            HuntayTextField.search(
              onSuffixTap: () => _showSnackBar(context, 'Buscar'),
            ),
            const SizedBox(height: 12),
            HuntayTextField.search(
              hintText: 'Seleccionar operación',
              readOnly: true,
              onTap: () => _showSnackBar(context, 'Abrir selector'),
              onSuffixTap: () => _showSnackBar(context, 'Buscar'),
            ),
            const SizedBox(height: 16),

            // ── .datePicker() ──────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: HuntayTextField.datePicker(
                    hintText: 'Fecha de inicio',
                    onTap: () => _showSnackBar(context, 'Fecha inicio'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HuntayTextField.datePicker(
                    hintText: 'Fecha final',
                    onTap: () => _showSnackBar(context, 'Fecha final'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ── .dropdown() ────────────────────────────────────────
            HuntayTextField.dropdown(
              hintText: 'Pago QR',
              prefixIcon: Icons.tune,
              onTap: () => _showSnackBar(context, 'Abrir dropdown'),
            ),
            const SizedBox(height: 12),
            HuntayTextField.dropdown(
              hintText: 'Seleccione la tienda',
              prefixIcon: Icons.storefront_outlined,
              onTap: () => _showSnackBar(context, 'Seleccionar tienda'),
            ),
            const SizedBox(height: 12),
            HuntayTextField.dropdown(
              hintText: 'Banco',
              onTap: () => _showSnackBar(context, 'Seleccionar banco'),
            ),
            const SizedBox(height: 16),

            // ── Default (préstamo) ─────────────────────────────────
            const HuntayTextField(
              hintText: 'Nombre del préstamo',
              prefixIcon: Icons.credit_card_outlined,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: HuntayTextField(
                    hintText: 'Día de pagos',
                    prefixIcon: Icons.calendar_today_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: HuntayTextField.amount(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: HuntayTextField.amount(hintText: 'Capital'),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: HuntayTextField.amount(
                    hintText: 'Tasa de interés',
                    prefixIcon: Icons.percent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ── .boldAmount() ──────────────────────────────────────
            Row(
              children: [
                const Expanded(
                  child: HuntayTextField.boldAmount(initialValue: '500'),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: HuntayTextField.boldAmount(initialValue: '500'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── Sección: HuntayButton ───────────────────────────────
            Text(
              'HuntayButton',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),

            // Fila 1: Dropdown primario, Dropdown secundario, Depositar negro
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                HuntayButton.dropdown(
                  text: 'BottonDropdown',
                  onPressed: () => _showSnackBar(context, 'Dropdown primario'),
                ),
                HuntayButton.dropdown(
                  text: 'BottonDropdown',
                  isPrimary: false,
                  onPressed: () => _showSnackBar(context, 'Dropdown secundario'),
                ),
                HuntayButton.deposit(
                  onPressed: () => _showSnackBar(context, 'Depositar'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Fila 2: Aceptar primario, Aceptar secundario, Retirar secundario
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                HuntayButton.primary(
                  text: 'Aceptar',
                  onPressed: () => _showSnackBar(context, 'Aceptar primario'),
                ),
                HuntayButton.secondary(
                  text: 'Aceptar',
                  onPressed: () => _showSnackBar(context, 'Aceptar secundario'),
                ),
                HuntayButton.withdraw(
                  onPressed: () => _showSnackBar(context, 'Retirar'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── Sección: Mensajes Emergentes (SnackBars) ────────────
            Text(
              'Mensajes Emergentes (SnackBars)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                HuntayButton(
                  text: 'Error',
                  backgroundColorOverride: const Color(0xFFD64545),
                  onPressed: () => const HuntaySnackbar.error(
                    title: 'Error',
                    description: 'Descripción',
                  ).show(context),
                ),
                HuntayButton(
                  text: 'Advertencia',
                  backgroundColorOverride: const Color(0xFFE6A23C),
                  onPressed: () => const HuntaySnackbar.warning(
                    title: 'Advertencia',
                    description: 'Descripción',
                  ).show(context),
                ),
                HuntayButton(
                  text: 'Satisfactorio',
                  backgroundColorOverride: const Color(0xFF4E9A51),
                  onPressed: () => const HuntaySnackbar.success(
                    title: 'Satisfactorio',
                    description: 'Descripción',
                  ).show(context),
                ),
                HuntayButton(
                  text: 'Información',
                  backgroundColorOverride: const Color(0xFF2F6F7E),
                  onPressed: () => const HuntaySnackbar.info(
                    title: 'Información',
                    description: 'Descripción',
                  ).show(context),
                ),
                HuntayButton(
                  text: 'Neutro',
                  backgroundColorOverride: const Color(0xFF2B2118),
                  onPressed: () => const HuntaySnackbar.neutral(
                    title: 'Neutro',
                    description: 'Descripción',
                  ).show(context),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── Sección: HuntayActionCard ──────────────────────────
            Text(
              'HuntayActionCard',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            HuntayActionCard.outline(
              title: 'Gestión de usuarios',
              subtitle: 'Asignar roles, crear nuevos accesos y\ngestionar permisos de colaborador',
              icon: const Icon(
                Icons.groups_outlined,
                color: Color(0xFFE1251B),
                size: 36,
              ),
              onTap: () => _showSnackBar(context, 'Gestión de usuarios'),
            ),
            const SizedBox(height: 16),
            HuntayActionCard.filled(
              title: 'Ingresar al Dashboard',
              subtitle: 'Consultar ingresos, egresos, prestamos\ny estadísticas financieras.',
              icon: const Icon(
                Icons.bar_chart,
                color: Colors.white,
                size: 36,
              ),
              onTap: () => _showSnackBar(context, 'Dashboard'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
