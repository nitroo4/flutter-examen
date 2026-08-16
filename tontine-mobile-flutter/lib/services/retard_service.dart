import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/retard.dart';

class RetardService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<Retard>> listByTontine(String tontineId) async {
    try {
      final res = await _dio.get('/retards/tontine/$tontineId');
      return (res.data['data'] as List).map((e) => Retard.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<List<Retard>> listByMembre(String membreId) async {
    try {
      final res = await _dio.get('/retards/membre/$membreId');
      return (res.data['data'] as List).map((e) => Retard.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
