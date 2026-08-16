import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/membre.dart';

class MembreService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<Membre>> listByTontine(String tontineId) async {
    try {
      final res = await _dio.get('/membres/tontine/$tontineId');
      return (res.data['data'] as List).map((e) => Membre.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Membre> create(Membre membre) async {
    try {
      final res = await _dio.post('/membres', data: membre.toJson());
      return Membre.fromJson(res.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Membre> update(String id, Map<String, dynamic> changes) async {
    try {
      final res = await _dio.put('/membres/$id', data: changes);
      return Membre.fromJson(res.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> delete(String id) async {
    try {
      await _dio.delete('/membres/$id');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
