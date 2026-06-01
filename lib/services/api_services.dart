import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://apimusic.ca-arboleda26.workers.dev/api/v1',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  )
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          debugPrint('');
          debugPrint('================ REQUEST ================');
          debugPrint('METHOD: ${options.method}');
          debugPrint('URL: ${options.baseUrl}${options.path}');
          debugPrint('HEADERS: ${options.headers}');
          debugPrint('BODY: ${options.data}');
          debugPrint('=========================================');
          debugPrint('');
          handler.next(options);
        },

        onResponse: (response, handler) {
          debugPrint('');
          debugPrint('================ RESPONSE ===============');
          debugPrint('STATUS: ${response.statusCode}');
          debugPrint('URL: ${response.requestOptions.path}');
          debugPrint('DATA: ${response.data}');
          debugPrint('=========================================');
          debugPrint('');
          handler.next(response);
        },

        onError: (error, handler) {
          debugPrint('');
          debugPrint('================ ERROR ==================');
          debugPrint('STATUS: ${error.response?.statusCode}');
          debugPrint('URL: ${error.requestOptions.path}');
          debugPrint('MESSAGE: ${error.message}');
          debugPrint('DATA: ${error.response?.data}');
          debugPrint('=========================================');
          debugPrint('');
          handler.next(error);
        },
      ),
    );
}