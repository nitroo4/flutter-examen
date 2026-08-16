import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/tontine.dart';

class TontineService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<Tontine>> list() async {
    try {
      final res = await _dio.get('/tontines');
      return (res.data['data'] as List).map((e) => Tontine.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Tontine> create(Tontine tontine) async {
    try {
      final res = await _dio.post('/tontines', data: tontine.toJson());
      return Tontine.fromJson(res.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Tontine> getById(String id) async {
    try {
      final res = await _dio.get('/tontines/$id');
      return Tontine.fromJson(res.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
