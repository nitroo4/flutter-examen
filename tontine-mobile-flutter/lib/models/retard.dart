class Retard {
  final String id;
  final String tontineId;
  final String membreId;
  final String? membreNom;
  final String cotisationId;
  final double montantRestant;
  final int joursRetard;
  final String statut; // ouvert | regularise

  Retard({
    required this.id,
    required this.tontineId,
    required this.membreId,
    this.membreNom,
    required this.cotisationId,
    required this.montantRestant,
    required this.joursRetard,
    required this.statut,
  });

  factory Retard.fromJson(Map<String, dynamic> json) {
    final membre = json['membre'];
    return Retard(
      id: json['_id'] as String,
      tontineId: json['tontine'] is String ? json['tontine'] as String : json['tontine']['_id'] as String,
      membreId: membre is String ? membre : membre['_id'] as String,
      membreNom: membre is Map ? [membre['nom'], membre['prenom']].where((e) => e != null).join(' ') : null,
      cotisationId: json['cotisation'] is String ? json['cotisation'] as String : json['cotisation']['_id'] as String,
      montantRestant: (json['montantRestant'] as num).toDouble(),
      joursRetard: json['joursRetard'] as int,
      statut: json['statut'] as String,
    );
  }
}
