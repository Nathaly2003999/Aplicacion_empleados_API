import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/empleado_model.dart'; // Asegúrate de que este archivo exista

class ApiService {
  static const String _baseUrl = 'https://api-empleados-zk4u.onrender.com';

  // --- CRUD EMPLEADOS (MAESTRO) ---

  static Future<List<EmpleadoModel>> getAll() async {
    final response = await http.get(Uri.parse('$_baseUrl/empleados'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data
          .map((e) => EmpleadoModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Error al cargar empleados');
    }
  }

  static Future<EmpleadoModel> create(EmpleadoModel empleado) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/empleados'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'nombre': empleado.nombre, 'cargo': empleado.cargo}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return EmpleadoModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception('Error creando empleado');
    }
  }

  static Future<void> delete(int id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/empleados/$id'));

    if (!(response.statusCode == 200 || response.statusCode == 204)) {
      throw Exception('Error: no se pudo eliminar el empleado con id: $id');
    }
  }

  //update
  static Future<EmpleadoModel> update(int id, EmpleadoModel empleado) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/empleados/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(empleado.toJson()),
    );
    if (response.statusCode == 200) {
      return EmpleadoModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception('Error al actualizar');
    }
  }

  // --- DETALLE (HORARIOS) ---

  static Future<List<dynamic>> getHorarios(int empleadoId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/empleados/$empleadoId/horarios'),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error leyendo horarios del empleado: $empleadoId');
    }
  }
}
