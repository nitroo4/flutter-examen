import 'package:flutter/foundation.dart';
import '../models/cotisation.dart';
import '../services/cotisation_service.dart';
import '../core/network/api_client.dart';

class CotisationProvider extends ChangeNotifier {
  final CotisationService _service = CotisationService();

  List<Cotisation> cotisations = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadByTontine(String tontineId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      cotisations = await _service.listByTontine(tontineId);
    } on ApiException catch (e) {
      errorMessage = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  List<Cotisation> get enAttente => cotisations.where((c) => c.statut == 'en_attente').toList();
  List<Cotisation> get payees => cotisations.where((c) => c.statut == 'payee').toList();
  List<Cotisation> get enRetard => cotisations.where((c) => c.statut == 'en_retard').toList();
}
