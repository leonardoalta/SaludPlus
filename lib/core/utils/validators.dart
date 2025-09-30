class Validators {
  static String? nombre(String? v) {
    if (v == null || v.trim().isEmpty) return 'Requerido';
    final t = v.trim();
    if (t.length < 2 || t.length > 60) return '2–60 caracteres';
    if (!RegExp(r'^[A-Za-zÁÉÍÓÚÜÑáéíóúüñ ]+$').hasMatch(t)) {
      return 'Solo letras y espacios';
    }
    return null;
  }

  static String? apellido(String? v) => nombre(v);

  static String? edad(String? v) {
    if (v == null || v.trim().isEmpty) return 'Requerido';
    final n = int.tryParse(v);
    if (n == null) return 'Número inválido';
    if (n < 0 || n > 120) return 'Rango 0–120';
    return null;
  }

  static String? telefono(String? v) {
    if (v == null || v.trim().isEmpty) return 'Requerido';
    final t = v.trim();
    if (!RegExp(r'^\+?\d{8,15}$').hasMatch(t)) {
      return '8–15 dígitos, + opcional';
    }
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Requerido';
    final t = v.trim();
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(t)) return 'Correo inválido';
    return null;
  }

  static String? curp(String? v) {
    if (v == null || v.trim().isEmpty) return 'Requerido';
    final t = v.trim().toUpperCase();
    if (!RegExp(r'^[A-Z]{4}\d{6}[HM][A-Z]{5}[A-Z0-9]\d$').hasMatch(t)) return 'CURP inválida';
    return null;
  }

  static String? direccion(String? v) {
    if (v == null || v.trim().isEmpty) return 'Requerido';
    if (v.trim().length < 5) return 'Muy corta';
    return null;
  }
}
