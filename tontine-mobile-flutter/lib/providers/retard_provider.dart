import 'package:flutter/foundation.dart';
import '../models/retard.dart';
import '../services/retard_service.dart';
import '../core/network/api_client.dart';

class RetardProvider extends ChangeNotifier {
  final RetardService _service = RetardService();

  List<Retard> retards = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadByTontine(String tontineId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      retards = await _service.listByTontine(tontineId);
    } on ApiException catch (e) {
      errorMessage = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
