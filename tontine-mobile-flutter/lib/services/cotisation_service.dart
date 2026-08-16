import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/cotisation.dart';

class CotisationService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<Cotisation>> listByTontine(String tontineId) async {
    try {
      final res = await _dio.get('/cotisations/tontine/$tontineId');
      return (res.data['data'] as List).map((e) => Cotisation.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<List<Cotisation>> listByMembre(String membreId) async {
    try {
      final res = await _dio.get('/cotisations/membre/$membreId');
      return (res.data['data'] as List).map((e) => Cotisation.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
