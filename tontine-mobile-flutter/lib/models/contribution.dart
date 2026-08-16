class Contribution {
  final String id;
  final String cotisationId;
  final String membreId;
  final double montant;
  final DateTime datePaiement;
  final String modePaiement;
  final String? reference;

  Contribution({
    required this.id,
    required this.cotisationId,
    required this.membreId,
    required this.montant,
    required this.datePaiement,
    required this.modePaiement,
    this.reference,
  });

  factory Contribution.fromJson(Map<String, dynamic> json) => Contribution(
        id: json['_id'] as String,
        cotisationId: json['cotisation'] is String ? json['cotisation'] as String : json['cotisation']['_id'] as String,
        membreId: json['membre'] is String ? json['membre'] as String : json['membre']['_id'] as String,
        montant: (json['montant'] as num).toDouble(),
        datePaiement: DateTime.parse(json['datePaiement'] as String),
        modePaiement: json['modePaiement'] as String? ?? 'especes',
        reference: json['reference'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'cotisation': cotisationId,
        'montant': montant,
        'modePaiement': modePaiement,
        if (reference != null) 'reference': reference,
      };
}
