import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/huntay_typography.dart';
import '../../../../core/utils/huntay_snackbars.dart';
import '../bloc/detalle_movimiento_bloc.dart';
import '../bloc/detalle_movimiento_state.dart';

class DetalleMovimientoScreen extends StatelessWidget {
  const DetalleMovimientoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DetalleMovimientoBloc, DetalleMovimientoState>(
      listener: (context, state) {
        if (state is DetalleMovimientoError) {
          HuntaySnackbar.error(
            title: 'Error',
            description: state.message,
          ).show(context);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: SafeArea(
            child: _buildBody(context, state),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, DetalleMovimientoState state) {
    if (state is DetalleMovimientoInitial || state is DetalleMovimientoLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE1251B),
          strokeWidth: 2.5,
        ),
      );
    }

    if (state is DetalleMovimientoError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            state.message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeBase,
              color: Color(0xFF616161),
            ),
          ),
        ),
      );
    }

    final detalle = (state as DetalleMovimientoLoaded).detalle;

    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 10, 26, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.arrow_back,
                  size: 18,
                  color: Color(0xFFE1251B),
                ),
                splashRadius: 18,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
              ),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Detalle movimiento',
                  style: TextStyle(
                    fontFamily: HuntayTypography.fontFamily,
                    fontSize: HuntayTypography.sizeTitle,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF212121),
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Color(0xFF222222), size: 22),
                splashRadius: 20,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _formatDateLong(detalle.fechaHoraMovimiento),
            style: const TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeBase,
              color: Color(0xFF616161),
            ),
          ),
          const SizedBox(height: 26),
          Center(
            child: Text(
              _formatAmount(detalle.montoTotalMonedaLocal),
              style: const TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeHeadline,
                color: Color(0xFF333333),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Divider(color: Color(0xFFE8B8B6), height: 1, thickness: 0.8),
          const SizedBox(height: 22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DataItem(
                  label: 'Operacion',
                  value: detalle.nombreOperacion,
                ),
              ),
              Expanded(
                child: _DataItem(
                  label: 'Fecha',
                  value: _formatDateShort(detalle.fechaHoraMovimiento),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DataItem(
                  label: 'Banco',
                  value: detalle.nombreBanco,
                ),
              ),
              Expanded(
                child: _DataItem(
                  label: 'Usuario',
                  value: detalle.nombreUsuario,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _DataItem(label: 'Notas', value: detalle.notas),
          const SizedBox(height: 24),
          const Text(
            'Respaldo Digital',
            style: TextStyle(
              fontFamily: HuntayTypography.fontFamily,
              fontSize: HuntayTypography.sizeTitle,
              fontWeight: FontWeight.w400,
              color: Color(0xFF4A4A4A),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F1F1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFDADADA), width: 1),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 112,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E0E0),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Text(
                      detalle.respaldoDigitalNombre ?? 'Sin comprobante adjunto',
                      style: const TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeBase,
                        color: Color(0xFF3A3A3A),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.remove_red_eye_outlined, color: Color(0xFF4A4A4A), size: 18),
                    SizedBox(height: 4),
                    Text(
                      'Ver Completo',
                      style: TextStyle(
                        fontFamily: HuntayTypography.fontFamily,
                        fontSize: HuntayTypography.sizeBase,
                        color: Color(0xFF3A3A3A),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE1251B),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 13),
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Editar Movimiento',
                style: TextStyle(
                  fontFamily: HuntayTypography.fontFamily,
                  fontSize: HuntayTypography.sizeBase,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatAmount(double value) {
    return value.toStringAsFixed(2);
  }

  String _formatDateLong(DateTime date) {
    const days = ['Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo'];
    const months = ['Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'];
    return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatDateShort(DateTime date) {
    const days = ['Lun', 'Mar', 'Mie', 'Jue', 'Vie', 'Sab', 'Dom'];
    const months = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    final yy = date.year.toString().substring(2);
    return '${days[date.weekday - 1]} ${date.day} ${months[date.month - 1]} $yy';
  }
}

class _DataItem extends StatelessWidget {
  const _DataItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeTitle,
            fontWeight: FontWeight.w400,
            color: Color(0xFF3C3C3C),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontFamily: HuntayTypography.fontFamily,
            fontSize: HuntayTypography.sizeBase,
            color: Color(0xFF7A7A7A),
          ),
        ),
      ],
    );
  }
}

