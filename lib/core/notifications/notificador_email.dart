import 'notificador.dart';

class NotificadorEmail implements Notificador {
  @override
  Future<void> enviar({required String destino, required String mensaje}) async {
    // En esta entrega solo simulamos
    // (en una futura versión, llamaríamos a un endpoint de email)
    // print para debug:
    // ignore: avoid_print
    print('[EMAIL] -> $destino : $mensaje');
  }
}
