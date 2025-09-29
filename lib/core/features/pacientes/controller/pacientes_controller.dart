import 'package:flutter/foundation.dart';
import '../../../../core/events/domain_event_bus.dart';
import '../../../../core/events/paciente_events.dart';
import '../domain/paciente_manager.dart';
import '../model/paciente.dart';

class PacientesController extends ChangeNotifier {
  final PacienteManager manager;
  PacientesController(this.manager);

  List<Paciente> _items = [];
  List<Paciente> get items => _items;

  bool _loading = false;
  bool get loading => _loading;

  String _search = '';
  String get search => _search;

  Future<void> loadAll() async {
    _loading = true;
    notifyListeners();

    final res = await manager.listar(search: _search);

    _loading = false;
    if (res.isOk) {
      _items = res.data!;
      notifyListeners();
    } else {
      notifyListeners();
      // Opcional: lanza una excepción para que la View muestre SnackBar
      throw Exception(res.error ?? 'No se pudo cargar la lista de pacientes');
    }
  }

  void setSearch(String value) {
    _search = value;
    loadAll();
  }

  Future<void> create(Paciente p) async {
    _loading = true;
    notifyListeners();

    final res = await manager.crear(p);

    _loading = false;
    if (res.isOk) {
      _items.insert(0, res.data!);
      notifyListeners();
      DomainEventBus.instance.publishPaciente(PacienteCreado(res.data!));
    } else {
      notifyListeners();
      throw Exception(res.error ?? 'No se pudo crear el paciente');
    }
  }

  Future<void> update(Paciente p) async {
    _loading = true;
    notifyListeners();

    final res = await manager.actualizar(p);

    _loading = false;
    if (res.isOk) {
      final idx = _items.indexWhere((e) => e.idPaciente == p.idPaciente);
      if (idx >= 0) _items[idx] = res.data!;
      notifyListeners();
      DomainEventBus.instance.publishPaciente(PacienteActualizado(res.data!));
    } else {
      notifyListeners();
      throw Exception(res.error ?? 'No se pudo actualizar el paciente');
    }
  }

  Future<void> delete(int id) async {
    _loading = true;
    notifyListeners();

    final res = await manager.eliminar(id);

    _loading = false;
    if (res.isOk) {
      _items.removeWhere((e) => e.idPaciente == id);
      notifyListeners();
      DomainEventBus.instance.publishPaciente(PacienteEliminado(id));
    } else {
      notifyListeners();
      throw Exception(res.error ?? 'No se pudo eliminar el paciente');
    }
  }
}
