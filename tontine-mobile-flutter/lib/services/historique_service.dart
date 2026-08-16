import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/historique_item.dart';

class HistoriqueService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<HistoriqueItem>> listByTontine(String tontineId, {int page = 1}) async {
    try {
      final res = await _dio.get('/historique/$tontineId', queryParameters: {'page': page});
      final items = res.data['data']['items'] as List;
      return items.map((e) => HistoriqueItem.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
