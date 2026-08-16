import 'package:flutter/foundation.dart';
import '../models/membre.dart';
import '../services/membre_service.dart';
import '../core/network/api_client.dart';

class MembreProvider extends ChangeNotifier {
  final MembreService _service = MembreService();

  List<Membre> membres = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> load(String tontineId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      membres = await _service.listByTontine(tontineId);
    } on ApiException catch (e) {
      errorMessage = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> add(Membre membre) async {
    try {
      final created = await _service.create(membre);
      membres.add(created);
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> remove(String id) async {
    try {
      await _service.delete(id);
      membres.removeWhere((m) => m.id == id);
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }
}
