import 'package:flutter/material.dart';
import '../model/paciente.dart';

class PacienteDetailView extends StatelessWidget {
  final Paciente paciente;
  const PacienteDetailView({super.key, required this.paciente});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de Paciente')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: DefaultTextStyle.merge(
          style: Theme.of(context).textTheme.titleMedium!,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ID: ${paciente.idPaciente}'),
              Text('Nombre: ${paciente.nombre} ${paciente.apellido}'),
              Text('Edad: ${paciente.edad}'),
              Text('Teléfono: ${paciente.telefono}'),
              const SizedBox(height: 8),
              Text('CURP: ${paciente.curp}'),
              Text('Correo: ${paciente.correo}'),
              Text('Dirección: ${paciente.direccion}'),
            ],
          ),
        ),
      ),
    );
  }
}

