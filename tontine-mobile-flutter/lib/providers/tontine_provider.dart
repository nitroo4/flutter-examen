import 'package:flutter/foundation.dart';
import '../models/tontine.dart';
import '../services/tontine_service.dart';
import '../core/network/api_client.dart';

/// Gère la liste des tontines de l'utilisateur + la tontine actuellement sélectionnée
/// (celle affichée dans les onglets Membres/Cotisations/Calendrier/...).
class TontineProvider extends ChangeNotifier {
  final TontineService _service = TontineService();

  List<Tontine> tontines = [];
  Tontine? selected;
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadTontines() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      tontines = await _service.list();
      selected ??= tontines.isNotEmpty ? tontines.first : null;
    } on ApiException catch (e) {
      errorMessage = e.message;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createTontine(Tontine tontine) async {
    try {
      final created = await _service.create(tontine);
      tontines.add(created);
      selected = created;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  void select(Tontine tontine) {
    selected = tontine;
    notifyListeners();
  }
}
