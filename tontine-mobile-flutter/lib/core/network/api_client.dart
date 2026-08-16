import 'package:dio/dio.dart';
import '../config/app_config.dart';
import '../utils/secure_storage.dart';

/// Client HTTP centralisé (Dio) : ajoute automatiquement le token JWT,
/// gère les timeouts et centralise les erreurs réseau.
class ApiClient {
  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SecureStorage.readToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._internal();
  late final Dio _dio;

  Dio get dio => _dio;
}

/// Exception applicative unifiée, construite à partir des réponses
/// d'erreur renvoyées par le backend (voir ApiError côté Express).
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  factory ApiException.fromDioError(DioException error) {
    final data = error.response?.data;
    final message = (data is Map && data['message'] != null)
        ? data['message'].toString()
        : "Une erreur est survenue, vérifiez votre connexion";
    return ApiException(message, statusCode: error.response?.statusCode);
  }

  @override
  String toString() => message;
}
