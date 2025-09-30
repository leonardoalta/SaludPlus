import '../../../../core/utils/result.dart';
import '../data/i_pacientes_repository.dart';
import '../model/paciente.dart';

class PacienteManager {
  final IPacientesRepository repo;
  PacienteManager(this.repo);

  Future<Result<List<Paciente>>> listar({String? search}) async {
    try {
      final items = await repo.list(search: search);
      return Result.ok(items);
    } catch (e) {
      return Result.fail(e.toString());
    }
  }

  Future<Result<Paciente>> crear(Paciente p) async {
    try {
      final nuevo = await repo.create(
        nombre: p.nombre,
        apellido: p.apellido,
        edad: p.edad,
        telefono: p.telefono,
        curp: p.curp,
        direccion: p.direccion,
        correo: p.correo,
      );
      return Result.ok(nuevo);
    } catch (e) {
      return Result.fail(e.toString());
    }
  }

  Future<Result<Paciente>> actualizar(Paciente p) async {
    try {
      final up = await repo.update(
        idPaciente: p.idPaciente,
        nombre: p.nombre,
        apellido: p.apellido,
        edad: p.edad,
        telefono: p.telefono,
        curp: p.curp,
        direccion: p.direccion,
        correo: p.correo,
      );
      return Result.ok(up);
    } catch (e) {
      return Result.fail(e.toString());
    }
  }

  Future<Result<void>> eliminar(int id) async {
    try {
      await repo.delete(id);
      return Result.ok(null);
    } catch (e) {
      return Result.fail(e.toString());
    }
  }
}
