import 'package:flutter/material.dart';

/// Logo de la marca Huntay.
///
/// Renderiza el ícono cuadrado rojo con la letra H
/// seguido del texto "HUNTAY" en Acre Bold.
///
/// Alineación por defecto: izquierda (igual al diseño de Login).
/// Para centrar, envuelve en un [Row] con [MainAxisAlignment.center].
class HuntayLogo extends StatelessWidget {
  const HuntayLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFE1251B),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Text(
              'H',
              style: TextStyle(
                fontFamily: 'Acre',
                fontWeight: FontWeight.w900,
                fontSize: 22,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'HUNTAY',
          style: TextStyle(
            fontFamily: 'Acre',
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Color(0xFF333333),
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

