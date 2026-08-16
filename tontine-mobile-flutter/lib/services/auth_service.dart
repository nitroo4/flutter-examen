import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../core/utils/secure_storage.dart';
import '../models/user.dart';

class AuthService {
  final Dio _dio = ApiClient.instance.dio;

  Future<User> login(String email, String password) async {
    try {
      final res = await _dio.post('/auth/login', data: {'email': email, 'password': password});
      final data = res.data['data'];
      await SecureStorage.saveToken(data['token'] as String);
      return User.fromJson(data['user'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<User> register({
    required String nom,
    String? prenom,
    required String email,
    String? telephone,
    required String password,
  }) async {
    try {
      final res = await _dio.post('/auth/register', data: {
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'telephone': telephone,
        'password': password,
      });
      final data = res.data['data'];
      await SecureStorage.saveToken(data['token'] as String);
      return User.fromJson(data['user'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<User?> me() async {
    try {
      final token = await SecureStorage.readToken();
      if (token == null) return null;
      final res = await _dio.get('/auth/me');
      return User.fromJson(res.data['data'] as Map<String, dynamic>);
    } on DioException {
      return null;
    }
  }

  Future<void> logout() => SecureStorage.clearToken();
}
