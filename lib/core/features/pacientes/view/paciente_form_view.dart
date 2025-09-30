import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/validators.dart';
import '../controller/pacientes_controller.dart';
import '../model/paciente.dart';

class PacienteFormView extends StatefulWidget {
  final Paciente? paciente;
  const PacienteFormView({super.key, this.paciente});

  @override
  State<PacienteFormView> createState() => _PacienteFormViewState();
}

class _PacienteFormViewState extends State<PacienteFormView> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _edad = TextEditingController();
  final _telefono = TextEditingController();

  // NUEVOS
  final _curp = TextEditingController();
  final _direccion = TextEditingController();
  final _correo = TextEditingController();

  @override
  void initState() {
    super.initState();
    final p = widget.paciente;
    if (p != null) {
      _nombre.text = p.nombre;
      _apellido.text = p.apellido;
      _edad.text = p.edad.toString();
      _telefono.text = p.telefono;
      _curp.text = p.curp;
      _direccion.text = p.direccion;
      _correo.text = p.correo;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.paciente != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Editar Paciente' : 'Nuevo Paciente')),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nombre,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: Validators.nombre,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _apellido,
              decoration: const InputDecoration(labelText: 'Apellido'),
              validator: Validators.apellido,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _edad,
              decoration: const InputDecoration(labelText: 'Edad'),
              keyboardType: TextInputType.number,
              validator: Validators.edad,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telefono,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              keyboardType: TextInputType.phone,
              validator: Validators.telefono,
            ),
            const SizedBox(height: 12),

            // NUEVOS CAMPOS
            TextFormField(
              controller: _curp,
              decoration: const InputDecoration(labelText: 'CURP'),
              textCapitalization: TextCapitalization.characters,
              validator: Validators.curp,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _direccion,
              decoration: const InputDecoration(labelText: 'Dirección'),
              validator: Validators.direccion,
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _correo,
              decoration: const InputDecoration(labelText: 'Correo electrónico'),
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
            ),

            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.save),
              label: Text(isEdit ? 'Guardar cambios' : 'Crear'),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() async {
    if (!_form.currentState!.validate()) return;

    final c = context.read<PacientesController>();
    final isEdit = widget.paciente != null;

    final p = (widget.paciente ??
        Paciente(
          idPaciente: 0, nombre: '', apellido: '', edad: 0, telefono: '',
          curp: '', direccion: '', correo: '',
        )).copyWith(
      nombre: _nombre.text.trim(),
      apellido: _apellido.text.trim(),
      edad: int.parse(_edad.text.trim()),
      telefono: _telefono.text.trim(),
      curp: _curp.text.trim().toUpperCase(),
      direccion: _direccion.text.trim(),
      correo: _correo.text.trim(),
    );

    try {
      if (isEdit) {
        await c.update(p);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Paciente actualizado')),
          );
        }
      } else {
        await c.create(p);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Paciente creado')),
          );
        }
      }
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error al guardar')),
        );
      }
    }
  }
}
