import 'dart:developer';

import 'package:app_music_front_ciaf/services/api_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Future<Map<String, dynamic>>
  login({
    required String username,
    required String password,
  }) async {
    try {
      final response =
      await ApiService.dio.post(
        '/users/login',
        data: {
          'nombre_usuario': username,
          'contrasena': password,
        },
      );
      final data = response.data['data'];
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token'],);
      return data;
    } catch (e) {
      log("Error al iniciar sesión: $e");
      throw Exception(
        'Error al iniciar sesión $e',
      );
    }
  }

  static Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      await ApiService.dio.post('/users/register',
        data: {
          'nombre_usuario': username,
          'correo': email,
          'tipo_usuario': 'usuario',
          'contrasena': password,
        },
      );
    } catch (e) {
      log("Error al registrar usuario: $e");
      throw Exception(
        'Error al registrar usuario: $e',
      );
    }
  }
}