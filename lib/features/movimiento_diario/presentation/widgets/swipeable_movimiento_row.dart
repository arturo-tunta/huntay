import 'package:flutter/material.dart';
import 'package:huntay/core/theme/huntay_typography.dart';
import 'package:huntay/features/movimiento_diario/domain/entities/movimiento_financiero_entity.dart';
import 'package:huntay/features/movimiento_diario/domain/entities/operacion_caja_entity.dart';

class SwipeableMovimientoRow extends StatefulWidget {
  const SwipeableMovimientoRow({
    super.key,
    required this.movimiento,
    required this.dateLabel,
    required this.onDelete,
    this.onTap,
  });

  final MovimientoFinancieroEntity movimiento;
  final String dateLabel;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  State<SwipeableMovimientoRow> createState() => _SwipeableMovimientoRowState();
}

class _SwipeableMovimientoRowState extends State<SwipeableMovimientoRow> {
  static const double _actionWidth = 108;
  static const Duration _animDuration = Duration(milliseconds: 180);

  double _offsetX = 0;

  void _animateTo(double target) {
    setState(() => _offsetX = target);
  }

  bool get _isOpen => _offsetX <= -(_actionWidth * 0.8);

  @override
  Widget build(BuildContext context) {
    final isEgreso = widget.movimiento.tipoMovimiento == TipoMovimientoFinanciero.egreso;
    final titleColor = widget.movimiento.descripcionConceptoMovimiento == 'Saldo Inicial'
        ? const Color(0xFF616161)
        : isEgreso
            ? const Color(0xFFE1251B)
            : const Color(0xFF0B7A4B);

    final amountColor = isEgreso ? const Color(0xFFE1251B) : const Color(0xFF333333);

    return ClipRect(
      child: GestureDetector(
        onHorizontalDragUpdate: (details) {
          final next = (_offsetX + details.delta.dx).clamp(-_actionWidth, 0.0);
          setState(() => _offsetX = next);
        },
        onHorizontalDragEnd: (details) {
          final velocity = details.primaryVelocity ?? 0;
          if (velocity < -120 || _offsetX <= -(_actionWidth * 0.55)) {
            _animateTo(-_actionWidth);
          } else {
            _animateTo(0);
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: _actionWidth,
                  child: _DeleteAction(
                    onDelete: () {
                      _animateTo(0);
                      widget.onDelete();
                    },
                  ),
                ),
              ),
            ),
            AnimatedContainer(
              duration: _animDuration,
              curve: Curves.easeOut,
              transform: Matrix4.translationValues(_offsetX, 0, 0),
              child: GestureDetector(
                onTap: _isOpen
                    ? () => _animateTo(0)
                    : widget.onTap,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 90,
                        child: Text(
                          widget.dateLabel,
                          style: const TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF616161),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 26,
                        child: widget.movimiento.tieneComentario
                            ? const Icon(
                                Icons.mode_comment_outlined,
                                size: 17,
                                color: Color(0xFF9E9E9E),
                              )
                            : const SizedBox.shrink(),
                      ),
                      Expanded(
                        child: Text(
                          widget.movimiento.descripcionConceptoMovimiento,
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w400,
                            color: titleColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 74,
                        child: Text(
                          _formatAmount(widget.movimiento.montoTotalMonedaLocal),
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontFamily: HuntayTypography.fontFamily,
                            fontSize: HuntayTypography.sizeBase,
                            fontWeight: FontWeight.w400,
                            color: amountColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatAmount(double value) {
    final raw = value.toStringAsFixed(2);
    if (raw.endsWith('00')) return value.toInt().toString();
    if (raw.endsWith('0')) return raw.substring(0, raw.length - 1);
    return raw;
  }
}

class _DeleteAction extends StatelessWidget {
  const _DeleteAction({required this.onDelete});

  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFEBEE),
      child: InkWell(
        onTap: onDelete,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.delete_outline, size: 18, color: Color(0xFFE1251B)),
            SizedBox(width: 6),
            Text(
              'Eliminar',
              style: TextStyle(
                fontFamily: HuntayTypography.fontFamily,
                fontSize: HuntayTypography.sizeBase,
                fontWeight: FontWeight.w400,
                color: Color(0xFFE1251B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
