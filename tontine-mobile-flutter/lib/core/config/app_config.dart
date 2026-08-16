/// Configuration globale de l'application.
/// En dev, l'émulateur Android utilise 10.0.2.2 pour joindre le localhost
/// de la machine hôte ; sur un vrai téléphone, mettre l'IP/domaine du serveur.
class AppConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:5000/api/v1',
  );

  static const String appName = 'Tontine';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
