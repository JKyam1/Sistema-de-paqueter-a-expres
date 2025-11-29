import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/usuario.dart';
import '../models/paquete.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8000';

  // login de usuario
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'usuario': Usuario.fromJson(data['usuario']),
        };
      } else {
        return {
          'success': false,
          'error': 'Email o contraseña incorrectos',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Error de conexión: $e',
      };
    }
  }

  // paquetes asignados a un usuario
  static Future<List<Paquete>> obtenerPaquetes(int usuarioId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/paquetes/$usuarioId'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> paquetesJson = data['paquetes'];
        return paquetesJson.map((json) => Paquete.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar paquetes');
      }
    } catch (e) {
      print('Error obteniendo paquetes: $e');
      return [];
    }
  }

  // registrarmos la entrega
  static Future<bool> registrarEntrega({
    required int paqueteId,
    required int usuarioId,
    required String fotoBase64,
    required double latitud,
    required double longitud,
    String notas = '',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/entregar'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'paquete_id': paqueteId,
          'usuario_id': usuarioId,
          'foto_base64': fotoBase64,
          'latitud': latitud,
          'longitud': longitud,
          'notas': notas,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Error registrando entrega: $e');
      return false;
    }
  }
}