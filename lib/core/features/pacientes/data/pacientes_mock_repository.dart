import 'dart:math';
import '../model/paciente.dart';
import 'i_pacientes_repository.dart';

class PacientesMockRepository implements IPacientesRepository {
  final List<Paciente> _db = [
    Paciente(
      idPaciente: 1, nombre: 'Ana', apellido: 'López', edad: 29, telefono: '+521234567890',
      curp: 'LOLA900101MDFRNN09', direccion: 'Calle 1 #123, CDMX', correo: 'ana@example.com',
    ),
    Paciente(
      idPaciente: 2, nombre: 'Bruno', apellido: 'Hernández', edad: 41, telefono: '+521112223334',
      curp: 'HEHB830512HPLRRS01', direccion: 'Av. Siempre Viva 742', correo: 'bruno@example.com',
    ),
  ];
  int _id = 3;

  @override
  Future<Paciente> create({
    required String nombre,
    required String apellido,
    required int edad,
    required String telefono,
    required String curp,
    required String direccion,
    required String correo,
  }) async {
    final p = Paciente(
      idPaciente: _id++,
      nombre: nombre,
      apellido: apellido,
      edad: edad,
      telefono: telefono,
      curp: curp,
      direccion: direccion,
      correo: correo,
    );
    _db.add(p);
    await Future.delayed(const Duration(milliseconds: 200));
    return p;
  }

  @override
  Future<void> delete(int idPaciente) async {
    _db.removeWhere((e) => e.idPaciente == idPaciente);
    await Future.delayed(const Duration(milliseconds: 150));
  }

  @override
  Future<Paciente> getById(int idPaciente) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return _db.firstWhere((e) => e.idPaciente == idPaciente);
  }

  @override
  Future<List<Paciente>> list({String? search, int page = 1, int size = 20}) async {
    await Future.delayed(const Duration(milliseconds: 150));
    var data = List<Paciente>.from(_db);
    if ((search ?? '').trim().isNotEmpty) {
      final s = search!.toLowerCase();
      data = data.where((p) =>
        p.nombre.toLowerCase().contains(s) ||
        p.apellido.toLowerCase().contains(s) ||
        p.curp.toLowerCase().contains(s) ||
        p.correo.toLowerCase().contains(s)).toList();
    }
    final start = max(0, (page - 1) * size);
    final end = min(start + size, data.length);
    return data.sublist(start, end);
  }

  @override
  Future<Paciente> update({
    required int idPaciente,
    required String nombre,
    required String apellido,
    required int edad,
    required String telefono,
    required String curp,
    required String direccion,
    required String correo,
  }) async {
    final idx = _db.indexWhere((e) => e.idPaciente == idPaciente);
    if (idx < 0) throw Exception('Paciente no encontrado');
    final updated = _db[idx].copyWith(
      nombre: nombre, apellido: apellido, edad: edad, telefono: telefono,
      curp: curp, direccion: direccion, correo: correo,
    );
    _db[idx] = updated;
    await Future.delayed(const Duration(milliseconds: 200));
    return updated;
  }
}
