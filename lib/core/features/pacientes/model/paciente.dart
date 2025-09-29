class Paciente {
  final int idPaciente;
  final String nombre;
  final String apellido;
  final int edad;
  final String telefono;

  Paciente({
    required this.idPaciente,
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.telefono,
  });

  factory Paciente.fromJson(Map<String, dynamic> json) => Paciente(
        idPaciente: (json['idPaciente'] ?? json['id']) as int, // ← tolerante
        nombre: json['nombre'] as String,
        apellido: json['apellido'] as String,
        edad: json['edad'] as int,
        telefono: json['telefono'] as String,
      );

  Map<String, dynamic> toJson() => {
        'idPaciente': idPaciente,
        'nombre': nombre,
        'apellido': apellido,
        'edad': edad,
        'telefono': telefono,
      };

  Paciente copyWith({
    int? idPaciente,
    String? nombre,
    String? apellido,
    int? edad,
    String? telefono,
  }) => Paciente(
        idPaciente: idPaciente ?? this.idPaciente,
        nombre: nombre ?? this.nombre,
        apellido: apellido ?? this.apellido,
        edad: edad ?? this.edad,
        telefono: telefono ?? this.telefono,
      );
}

