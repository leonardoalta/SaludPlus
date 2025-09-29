import '../features/pacientes/model/paciente.dart';

abstract class PacienteEvent {}

class PacienteCreado extends PacienteEvent {
  final Paciente paciente;
  PacienteCreado(this.paciente);
}

class PacienteActualizado extends PacienteEvent {
  final Paciente paciente;
  PacienteActualizado(this.paciente);
}

class PacienteEliminado extends PacienteEvent {
  final int idPaciente;
  PacienteEliminado(this.idPaciente);
}
