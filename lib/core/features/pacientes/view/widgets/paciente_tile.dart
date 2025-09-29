import 'package:flutter/material.dart';
import '../../model/paciente.dart';

class PacienteTile extends StatelessWidget {
  final Paciente paciente;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const PacienteTile({
    super.key,
    required this.paciente,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('${paciente.nombre} ${paciente.apellido}'),
      subtitle: Text('Edad: ${paciente.edad}  ·  Tel: ${paciente.telefono}'),
      trailing: Wrap(spacing: 4, children: [
        IconButton(icon: const Icon(Icons.visibility), onPressed: onView),
        IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
        IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
      ]),
    );
  }
}
