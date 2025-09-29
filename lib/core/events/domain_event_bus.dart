import 'dart:async';
import 'paciente_events.dart';

/// EventBus muy simple para dominio Paciente
class DomainEventBus {
  DomainEventBus._internal();
  static final DomainEventBus instance = DomainEventBus._internal();

  final StreamController<PacienteEvent> _pacienteController =
      StreamController<PacienteEvent>.broadcast();

  Stream<PacienteEvent> get pacienteStream => _pacienteController.stream;

  void publishPaciente(PacienteEvent event) {
    _pacienteController.add(event);
  }

  void dispose() {
    _pacienteController.close();
  }
}
