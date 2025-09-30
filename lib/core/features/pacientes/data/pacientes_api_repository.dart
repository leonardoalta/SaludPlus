import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/network/api_client.dart';
import '../model/paciente.dart';
import 'i_pacientes_repository.dart';

class PacientesApiRepository implements IPacientesRepository {
  final _api = ApiClient.instance;
  static const _base = '/saludplus';

  void _ensureSuccess(http.Response r) {
    if (r.statusCode < 200 || r.statusCode >= 300) {
      throw Exception('HTTP ${r.statusCode}: ${r.body}');
    }
  }

  @override
  Future<List<Paciente>> list({String? search, int page = 1, int size = 20}) async {
    final q = '?page=${page - 1}&size=$size';
    final res = await _api.get('$_base$q');
    _ensureSuccess(res);

    final body = jsonDecode(res.body);
    final List content =
        body is Map<String, dynamic> && body['content'] is List ? body['content'] : (body as List);

    return content.cast<Map<String, dynamic>>().map(Paciente.fromJson).toList();
  }

  @override
  Future<Paciente> getById(int idPaciente) async {
    final res = await _api.get('$_base/$idPaciente');
    _ensureSuccess(res);
    return Paciente.fromJson(jsonDecode(res.body));
    }

  @override
  Future<Paciente> create({
    required String nombre,
    required String apellido,
    required int edad,
    required String telefono,
    required String curp,
    required String direccion,
    required String correo,
  }) async {
    final res = await _api.post('$_base', {
      'nombre': nombre,
      'apellido': apellido,
      'edad': edad,
      'telefono': telefono,
      'curp': curp,
      'direccion': direccion,
      'correo': correo,
    });
    _ensureSuccess(res);
    return Paciente.fromJson(jsonDecode(res.body));
  }

  @override
  Future<Paciente> update({
    required int idPaciente,
    required String nombre,
    required String apellido,
    required int edad,
    required String telefono,
    required String curp,
    required String direccion,
    required String correo,
  }) async {
    final res = await _api.put('$_base/$idPaciente', {
      'nombre': nombre,
      'apellido': apellido,
      'edad': edad,
      'telefono': telefono,
      'curp': curp,
      'direccion': direccion,
      'correo': correo,
    });
    _ensureSuccess(res);
    return Paciente.fromJson(jsonDecode(res.body));
  }

  // (Opcional) PATCH si lo usas en otro flujo
  Future<Paciente> patch({
    required int idPaciente,
    String? nombre,
    String? apellido,
    int? edad,
    String? telefono,
    String? curp,
    String? direccion,
    String? correo,
  }) async {
    final body = <String, dynamic>{
      if (nombre != null) 'nombre': nombre,
      if (apellido != null) 'apellido': apellido,
      if (edad != null) 'edad': edad,
      if (telefono != null) 'telefono': telefono,
      if (curp != null) 'curp': curp,
      if (direccion != null) 'direccion': direccion,
      if (correo != null) 'correo': correo,
    };
    final res = await _api.patch('$_base/$idPaciente', body);
    _ensureSuccess(res);
    return Paciente.fromJson(jsonDecode(res.body));
  }

  @override
  Future<void> delete(int idPaciente) async {
    final res = await _api.delete('$_base/$idPaciente');
    if (res.statusCode != 204) _ensureSuccess(res);
  }
}
