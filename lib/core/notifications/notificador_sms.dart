import 'notificador.dart';

class NotificadorSMS implements Notificador {
  @override
  Future<void> enviar({required String destino, required String mensaje}) async {
    // Simulación SMS
    // ignore: avoid_print
    print('[SMS] -> $destino : $mensaje');
  }
}
