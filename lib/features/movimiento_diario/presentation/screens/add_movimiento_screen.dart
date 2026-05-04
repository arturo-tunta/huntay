import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_bottom_sheet.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/repositories/movimiento_diario_repository_impl.dart';
import '../../domain/entities/operacion_caja_entity.dart';
import '../../domain/usecases/create_movimiento_financiero_usecase.dart';
import '../../domain/usecases/get_cuentas_bancarias_usecase.dart';
import '../../domain/usecases/get_operaciones_caja_usecase.dart';
import 'buscar_operaciones_screen.dart';
import '../bloc/add_movimiento_bloc.dart';
import '../bloc/add_movimiento_event.dart';
import '../bloc/add_movimiento_state.dart';

class AddMovimientoScreen extends StatelessWidget {
  const AddMovimientoScreen({
    super.key,
    required this.periodoId,
    required this.periodoEtiqueta,
  });

  final String periodoId;
  final String periodoEtiqueta;

  @override
  Widget build(BuildContext context) {
    final repo = MovimientoDiarioRepositoryImpl();
    return BlocProvider(
      create: (_) => AddMovimientoBloc(
        periodoId: periodoId,
        periodoEtiqueta: periodoEtiqueta,
        getOperacionesCaja: GetOperacionesCajaUsecase(repo),
        getCuentasBancarias: GetCuentasBancariasUsecase(repo),
        createMovimiento: CreateMovimientoFinancieroUsecase(repo),
      )..add(const AddMovimientoInitialized()),
      child: const _AddMovimientoView(),
    );
  }
}

class _AddMovimientoView extends StatefulWidget {
  const _AddMovimientoView();

  @override
  State<_AddMovimientoView> createState() => _AddMovimientoViewState();
}

class _AddMovimientoViewState extends State<_AddMovimientoView> {
  late final TextEditingController _fechaController;
  late final TextEditingController _operacionController;
  late final TextEditingController _bancoController;
  late final TextEditingController _montoController;
  late final TextEditingController _detalleController;
  late final TextEditingController _comprobanteController;

  @override
  void initState() {
    super.initState();
    _fechaController = TextEditingController();
    _operacionController = TextEditingController();
    _bancoController = TextEditingController();
    _montoController = TextEditingController();
    _detalleController = TextEditingController();
    _comprobanteController = TextEditingController();
  }

  @override
  void dispose() {
    _fechaController.dispose();
    _operacionController.dispose();
    _bancoController.dispose();
    _montoController.dispose();
    _detalleController.dispose();
    _comprobanteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddMovimientoBloc, AddMovimientoState>(
      listener: (context, state) {
        if (state.status == AddMovimientoStatus.failure && state.message != null) {
          HuntaySnackbar.error(title: 'Error', description: state.message!).show(context);
        }

        if (state.status == AddMovimientoStatus.success && state.message != null) {
          HuntaySnackbar.success(title: 'Listo', description: state.message!).show(context);
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        _syncControllers(state);

        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Header(onClose: () => Navigator.of(context).pop(false)),
                  const SizedBox(height: 6),
                  Text(
                    'Periodo ${state.periodoEtiqueta}',
                    style: const TextStyle(
                      fontFamily: HuntayTypography.fontFamily,
                      fontSize: HuntayTypography.sizeBase,
                      color: Color(0xFF555555),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (state.status == AddMovimientoStatus.loading) ...[
                    const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE1251B),
                          strokeWidth: 2.5,
                        ),
                      ),
                    ),
                  ] else ...[
                    _buildForm(context, state),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildForm(BuildContext context, AddMovimientoState state) {
    final bloc = context.read<AddMovimientoBloc>();
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: HuntayTextField.datePicker(
                    hintText: 'Fecha de operacion',
                    controller: _fechaController,
                    onTap: () => _pickFecha(context, state.fechaSeleccionada),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 108,
                  child: _SmallInfo(
                    label: 'Periodo',
                    value: state.periodoEtiqueta,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: HuntayTextField.search(
                    hintText: 'Operacion',
                    readOnly: true,
                    controller: _operacionController,
                    onTap: () => _pickOperacion(context, state),
                    onSuffixTap: () => _pickOperacion(context, state),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 108,
                  child: _SmallInfo(
                    label: _operationMetaLabel(state),
                    value: _operationMetaValue(state),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: HuntayTextField.dropdown(
                    hintText: 'Banco',
                    controller: _bancoController,
                    onTap: () => _pickCuenta(context, state),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: HuntayTextField.amount(
                    hintText: 'Monto',
                    controller: _montoController,
                    onChanged: (value) =>
                        bloc.add(AddMovimientoMontoChanged(value)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            HuntayTextField(
              hintText: 'Detalle u observacion',
              prefixIcon: Icons.circle_outlined,
              controller: _detalleController,
              onChanged: (value) => bloc.add(AddMovimientoDetalleChanged(value)),
            ),
            const SizedBox(height: 10),
            HuntayTextField.attachment(
              hintText: 'Seleccione el comprobante de pago',
              onTap: () => bloc.add(const AddMovimientoComprobanteMockAttached()),
              onSuffixTap: () =>
                  bloc.add(const AddMovimientoComprobanteMockAttached()),
              errorText: state.status == AddMovimientoStatus.failure &&
                      (state.message ?? '').contains('comprobante')
                  ? state.message
                  : null,
            ),
            if (state.comprobanteNombre != null) ...[
              const SizedBox(height: 6),
              Text(
                state.comprobanteNombre!,
                style: const TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeBase,
                  color: Color(0xFF6F6F6F),
                ),
              ),
            ],
            const SizedBox(height: 24),
            HuntayButton.primary(
              text: state.status == AddMovimientoStatus.submitting
                  ? 'Guardando...'
                  : 'Guardar movimiento',
              onPressed: state.isSubmitEnabled
                  ? () => bloc.add(const AddMovimientoSubmitted())
                  : () {},
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFecha(BuildContext context, DateTime? initialDate) async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: DateTime(now.year - 3),
      lastDate: now,
    );

    if (selected == null || !context.mounted) return;
    context.read<AddMovimientoBloc>().add(AddMovimientoFechaChanged(selected));
  }

  Future<void> _pickOperacion(
    BuildContext context,
    AddMovimientoState state,
  ) async {
    final selected = await Navigator.of(context).push<OperacionCajaEntity>(
      MaterialPageRoute(
        builder: (_) => BuscarOperacionesScreen(
          operaciones: state.operaciones,
          selectedOperacionId: state.idOperacionSeleccionada,
        ),
      ),
    );

    if (selected == null || !context.mounted) return;

    context
        .read<AddMovimientoBloc>()
        .add(AddMovimientoOperacionChanged(selected.idOperacionCaja));
  }

  Future<void> _pickCuenta(
    BuildContext context,
    AddMovimientoState state,
  ) async {
    final selected = await HuntayBottomSheet.showSimpleList(
      context,
      title: 'Seleccionar banco',
      items: state.cuentas.map((item) => item.nombreCuentaBancaria).toList(),
    );

    if (selected == null || !context.mounted) return;

    final cuenta = state.cuentas.firstWhere(
      (item) => item.nombreCuentaBancaria == selected,
      orElse: () => state.cuentas.first,
    );

    context
        .read<AddMovimientoBloc>()
        .add(AddMovimientoCuentaChanged(cuenta.idCuentaBancaria));
  }

  void _syncControllers(AddMovimientoState state) {
    _fechaController.text = state.fechaSeleccionada == null
        ? ''
        : _formatDate(state.fechaSeleccionada!);
    _operacionController.text = state.operacionSeleccionada?.nombreOperacionCaja ?? '';
    _bancoController.text = state.cuentaSeleccionada?.nombreCuentaBancaria ?? '';

    if (_montoController.text != state.monto) {
      _montoController.text = state.monto;
      _montoController.selection = TextSelection.collapsed(
        offset: _montoController.text.length,
      );
    }

    if (_detalleController.text != state.detalle) {
      _detalleController.text = state.detalle;
      _detalleController.selection = TextSelection.collapsed(
        offset: _detalleController.text.length,
      );
    }

    _comprobanteController.text = state.comprobanteNombre ?? '';
  }

  String _formatDate(DateTime value) {
    final day = value.day.toString().padLeft(2, '0');
    final month = value.month.toString().padLeft(2, '0');
    return '$day/$month/${value.year}';
  }

  String _operationMetaLabel(AddMovimientoState state) {
    final op = state.operacionSeleccionada;
    if (op == null) return 'Movimiento';
    return op.tipoMovimientoFinanciero == TipoMovimientoFinanciero.ingreso
        ? 'Ingresos'
        : 'Egresos';
  }

  String _operationMetaValue(AddMovimientoState state) {
    final op = state.operacionSeleccionada;
    if (op == null) return '-';
    return op.tipoMovimientoFinanciero == TipoMovimientoFinanciero.ingreso
        ? 'Ingresos por ventas'
        : 'Egresos operativos';
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).pop(false),
          icon: const Icon(Icons.arrow_back, color: Color(0xFFE1251B), size: 18),
          splashRadius: 18,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
        ),
        const SizedBox(width: 6),
        const Expanded(
          child: Text(
            'Agregar movimiento diario',
            style: TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: 26,
              fontWeight: FontWeight.w500,
              color: Color(0xFF212121),
            ),
          ),
        ),
        IconButton(
          onPressed: onClose,
          icon: const Icon(Icons.close, color: Color(0xFF222222), size: 22),
          splashRadius: 20,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
        ),
      ],
    );
  }
}

class _SmallInfo extends StatelessWidget {
  const _SmallInfo({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF9E9E9E),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF8B8B8B),
          ),
        ),
      ],
    );
  }
}

