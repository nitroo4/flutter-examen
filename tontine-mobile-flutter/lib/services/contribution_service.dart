import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/contribution.dart';

class ContributionService {
  final Dio _dio = ApiClient.instance.dio;

  Future<Contribution> creer({
    required String cotisationId,
    required double montant,
    required String modePaiement,
    String? reference,
  }) async {
    try {
      final res = await _dio.post('/contributions', data: {
        'cotisation': cotisationId,
        'montant': montant,
        'modePaiement': modePaiement,
        if (reference != null) 'reference': reference,
      });
      return Contribution.fromJson(res.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<List<Contribution>> listByCotisation(String cotisationId) async {
    try {
      final res = await _dio.get('/contributions/cotisation/$cotisationId');
      return (res.data['data'] as List).map((e) => Contribution.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
