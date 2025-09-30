class Paciente {
  final int idPaciente;
  final String nombre;
  final String apellido;
  final int edad;
  final String telefono;

  // NUEVOS
  final String curp;
  final String direccion;
  final String correo;

  Paciente({
    required this.idPaciente,
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.telefono,
    required this.curp,
    required this.direccion,
    required this.correo,
  });

  factory Paciente.fromJson(Map<String, dynamic> json) => Paciente(
        idPaciente: (json['idPaciente'] ?? json['id']) as int,
        nombre: json['nombre'] as String,
        apellido: json['apellido'] as String,
        edad: json['edad'] as int,
        telefono: json['telefono'] as String,
        curp: json['curp'] as String,
        direccion: json['direccion'] as String,
        correo: json['correo'] as String,
      );

  Map<String, dynamic> toJson() => {
        'idPaciente': idPaciente,
        'nombre': nombre,
        'apellido': apellido,
        'edad': edad,
        'telefono': telefono,
        'curp': curp,
        'direccion': direccion,
        'correo': correo,
      };

  Paciente copyWith({
    int? idPaciente,
    String? nombre,
    String? apellido,
    int? edad,
    String? telefono,
    String? curp,
    String? direccion,
    String? correo,
  }) =>
      Paciente(
        idPaciente: idPaciente ?? this.idPaciente,
        nombre: nombre ?? this.nombre,
        apellido: apellido ?? this.apellido,
        edad: edad ?? this.edad,
        telefono: telefono ?? this.telefono,
        curp: curp ?? this.curp,
        direccion: direccion ?? this.direccion,
        correo: correo ?? this.correo,
      );
}

