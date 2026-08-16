import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/seance.dart';

class CalendrierService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<Seance>> listByTontine(String tontineId) async {
    try {
      final res = await _dio.get('/calendrier/$tontineId');
      return (res.data['data'] as List).map((e) => Seance.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<List<Seance>> generer(String tontineId) async {
    try {
      final res = await _dio.post('/calendrier/$tontineId/generer');
      return (res.data['data'] as List).map((e) => Seance.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Seance?> prochaine(String tontineId) async {
    try {
      final res = await _dio.get('/calendrier/$tontineId/prochaine');
      return res.data['data'] == null ? null : Seance.fromJson(res.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
