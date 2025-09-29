import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/reception_theme.dart';
import '../controller/pacientes_controller.dart';
import '../model/paciente.dart';
import 'paciente_form_view.dart';
import 'paciente_detail_view.dart';
import 'widgets/empty_state.dart';
import 'widgets/status_badge.dart';
import 'widgets/side_summary.dart';

class PacientesListView extends StatefulWidget {
  const PacientesListView({super.key});
  @override
  State<PacientesListView> createState() => _PacientesListViewState();
}

class _PacientesListViewState extends State<PacientesListView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<PacientesController>().loadAll());
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<PacientesController>();

    final table = _TablaPacientes(
      items: c.items,
      loading: c.loading,
      onSearch: c.setSearch,
      onView: _goDetail,
      onEdit: _goForm,          // ← ahora acepta Paciente?
      onDelete: _confirmDelete,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1000;
        if (!isWide) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(children: [const SideSummary(), const SizedBox(height: 16), table]),
          );
        }
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [const SizedBox(width: 280, child: SideSummary()), const SizedBox(width: 16), Expanded(child: table)],
          ),
        );
      },
    );
  }

  void _goForm(Paciente? p) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => PacienteFormView(paciente: p),
    ));
  }

  void _goDetail(Paciente p) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => PacienteDetailView(paciente: p)));
  }

  void _confirmDelete(Paciente p) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar paciente'),
        content: Text('¿Eliminar a ${p.nombre} ${p.apellido}?'),
        actions: [
          OutlinedButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (ok == true) {
      await context.read<PacientesController>().delete(p.idPaciente);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Paciente eliminado')));
      }
    }
  }
}

class _TablaPacientes extends StatelessWidget {
  final List<Paciente> items;
  final bool loading;
  final ValueChanged<String> onSearch;
  final void Function(Paciente) onView;
  final void Function(Paciente?) onEdit;  // ← acepta null
  final void Function(Paciente) onDelete;

  const _TablaPacientes({
    required this.items,
    required this.loading,
    required this.onSearch,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: onSearch,
                    decoration: const InputDecoration(
                      hintText: 'Buscar por nombre, apellido o ID',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => onEdit(null), // ← NUEVO: enviar null
                  icon: const Icon(Icons.add),
                  label: const Text('Nuevo'),
                ),
              ],
            ),
          ),
          if (loading) const LinearProgressIndicator(),
          const Divider(height: 16),
          Container(
            color: RxColors.panelBg,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: const Row(children: [
              _CellHeader('ID', flex: 2),
              _CellHeader('Paciente', flex: 5),
              _CellHeader('Edad', flex: 2),
              _CellHeader('Teléfono', flex: 3),
              _CellHeader('Estado', flex: 3),
              _CellHeader('Acciones', flex: 3, alignEnd: true),
            ]),
          ),
          if (items.isEmpty && !loading)
            const Padding(padding: EdgeInsets.all(24), child: EmptyState(message: 'No hay pacientes'))
          else
            ...items.map((p) => _RowPaciente(
                  paciente: p,
                  onView: () => onView(p),
                  onEdit: () => onEdit(p),   // ← pasa el paciente al editar
                  onDelete: () => onDelete(p),
                )),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _RowPaciente extends StatelessWidget {
  final Paciente paciente;
  final VoidCallback onView, onEdit, onDelete;

  const _RowPaciente({
    required this.paciente,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final estados = [
      EstadoReserva.confirmada,
      EstadoReserva.entrada,
      EstadoReserva.provisional,
      EstadoReserva.prereserva,
      EstadoReserva.salida
    ];
    final estado = estados[paciente.idPaciente % estados.length];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: RxColors.outline))),
      child: Row(
        children: [
          _CellText('#${paciente.idPaciente}', flex: 2),
          _CellText('${paciente.nombre} ${paciente.apellido}', flex: 5),
          _CellText('${paciente.edad}', flex: 2),
          _CellText(paciente.telefono, flex: 3),
          const SizedBox(width: 8),
          Expanded(flex: 3, child: Align(alignment: Alignment.centerLeft, child: StatusBadge(estado: estado))),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                spacing: 6,
                children: [
                  _Btn(icon: Icons.remove_red_eye, onTap: onView),
                  _Btn(icon: Icons.edit, onTap: onEdit),
                  _Btn(icon: Icons.copy, onTap: (){}),
                  _Btn(icon: Icons.delete, onTap: onDelete, danger: true),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _CellHeader extends StatelessWidget {
  final String text;
  final int flex;
  final bool alignEnd;
  const _CellHeader(this.text, {this.flex = 1, this.alignEnd = false});
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: const Color(0xFF64748B),
          fontWeight: FontWeight.w600,
        );
    return Expanded(
      flex: flex,
      child: Align(
        alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
        child: Text(text, style: style),
      ),
    );
  }
}

class _CellText extends StatelessWidget {
  final String text;
  final int flex;
  const _CellText(this.text, {this.flex = 1});
  @override
  Widget build(BuildContext context) {
    return Expanded(flex: flex, child: Text(text));
  }
}

class _Btn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool danger;
  const _Btn({required this.icon, required this.onTap, this.danger = false});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: danger ? RxColors.danger.withOpacity(.1) : RxColors.inBlue.withOpacity(.08),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: (danger ? RxColors.danger : RxColors.inBlue).withOpacity(.4)),
        ),
        child: Icon(icon, size: 16, color: danger ? RxColors.danger : RxColors.inBlue),
      ),
    );
  }
}
