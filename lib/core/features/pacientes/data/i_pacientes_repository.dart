import '../model/paciente.dart';

abstract class IPacientesRepository {
  Future<List<Paciente>> list({String? search, int page = 1, int size = 20});
  Future<Paciente> getById(int idPaciente);
  Future<Paciente> create({
    required String nombre,
    required String apellido,
    required int edad,
    required String telefono,
  });
  Future<Paciente> update({
    required int idPaciente,
    required String nombre,
    required String apellido,
    required int edad,
    required String telefono,
  });
  Future<void> delete(int idPaciente);
}
