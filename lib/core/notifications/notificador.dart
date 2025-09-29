abstract class Notificador {
  Future<void> enviar({required String destino, required String mensaje});
}
