import 'package:flutter/foundation.dart';
import '../services/contribution_service.dart';
import '../core/network/api_client.dart';

class ContributionProvider extends ChangeNotifier {
  final ContributionService _service = ContributionService();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> enregistrer({
    required String cotisationId,
    required double montant,
    required String modePaiement,
    String? reference,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      await _service.creer(
        cotisationId: cotisationId,
        montant: montant,
        modePaiement: modePaiement,
        reference: reference,
      );
      isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      errorMessage = e.message;
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
