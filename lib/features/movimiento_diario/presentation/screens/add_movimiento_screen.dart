import 'package:flutter/material.dart';

class AddMovimientoScreen extends StatelessWidget {
  const AddMovimientoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Movimiento'),
      ),
      body: const Center(
        child: Text('Formulario para agregar movimiento'),
      ),
    );
  }
}

