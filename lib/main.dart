import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'core/notifications/notificador.dart';
import 'core/notifications/notificador_email.dart';
import 'core/features/pacientes/controller/pacientes_controller.dart';
import 'core/features/pacientes/data/i_pacientes_repository.dart';
import 'core/features/pacientes/data/pacientes_mock_repository.dart';
import 'core/features/pacientes/data/pacientes_api_repository.dart';
import 'core/features/pacientes/domain/paciente_manager.dart';

// Cambia a false cuando el backend esté listo
const useMockRepo = false;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final IPacientesRepository repo =
      useMockRepo ? PacientesMockRepository() : PacientesApiRepository();

  final manager = PacienteManager(repo); // SRP
  final Notificador notificador = NotificadorEmail(); // OCP (inyectable)

  // Notificador no se usa aún en flujo visual, pero está listo para agregarse
  // cuando se definan políticas de aviso (email/sms) en el frontend.

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => PacientesController(manager)),
    ],
    child: const SGCMApp(),
  ));
}

