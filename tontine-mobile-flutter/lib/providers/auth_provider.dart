import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';
import '../core/network/api_client.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  User? user;
  AuthStatus status = AuthStatus.unknown;
  String? errorMessage;
  bool isLoading = false;

  Future<void> checkAuth() async {
    final result = await _service.me();
    user = result;
    status = result != null ? AuthStatus.authenticated : AuthStatus.unauthenticated;
    notifyListeners();
  }

  Future<bool> login(String email, String password) => _run(() async {
        user = await _service.login(email, password);
        status = AuthStatus.authenticated;
      });

  Future<bool> register({
    required String nom,
    String? prenom,
    required String email,
    String? telephone,
    required String password,
  }) =>
      _run(() async {
        user = await _service.register(
          nom: nom,
          prenom: prenom,
          email: email,
          telephone: telephone,
          password: password,
        );
        status = AuthStatus.authenticated;
      });

  Future<void> logout() async {
    await _service.logout();
    user = null;
    status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  Future<bool> _run(Future<void> Function() action) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      await action();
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
