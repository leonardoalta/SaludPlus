enum TipoUsuario { paciente, medico, administrador }

abstract class UsuarioBase {
  final int id;
  final String nombre;
  UsuarioBase({required this.id, required this.nombre});
}

class PacienteUser extends UsuarioBase {
  PacienteUser({required int id, required String nombre})
      : super(id: id, nombre: nombre);
}

class MedicoUser extends UsuarioBase {
  MedicoUser({required int id, required String nombre})
      : super(id: id, nombre: nombre);
}

class AdminUser extends UsuarioBase {
  AdminUser({required int id, required String nombre})
      : super(id: id, nombre: nombre);
}

class UsuarioFactory {
  static UsuarioBase create(
      {required TipoUsuario tipo,
      required int id,
      required String nombre}) {
    switch (tipo) {
      case TipoUsuario.paciente:
        return PacienteUser(id: id, nombre: nombre);
      case TipoUsuario.medico:
        return MedicoUser(id: id, nombre: nombre);
      case TipoUsuario.administrador:
        return AdminUser(id: id, nombre: nombre);
    }
  }
}
