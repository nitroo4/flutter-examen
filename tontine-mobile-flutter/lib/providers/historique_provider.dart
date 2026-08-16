import 'package:flutter/foundation.dart';
import '../models/historique_item.dart';
import '../services/historique_service.dart';
import '../core/network/api_client.dart';

class HistoriqueProvider extends ChangeNotifier {
  final HistoriqueService _service = HistoriqueService();

  List<HistoriqueItem> items = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> load(String tontineId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      items = await _service.listByTontine(tontineId);
    } on ApiException catch (e) {
      errorMessage = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
