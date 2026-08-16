import 'package:flutter/foundation.dart';
import '../models/seance.dart';
import '../services/calendrier_service.dart';
import '../core/network/api_client.dart';

class CalendrierProvider extends ChangeNotifier {
  final CalendrierService _service = CalendrierService();

  List<Seance> seances = [];
  Seance? prochaineSeance;
  bool isLoading = false;
  String? errorMessage;

  Future<void> load(String tontineId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      seances = await _service.listByTontine(tontineId);
      prochaineSeance = await _service.prochaine(tontineId);
    } on ApiException catch (e) {
      errorMessage = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> genererCalendrier(String tontineId) async {
    try {
      seances = await _service.generer(tontineId);
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }
}
