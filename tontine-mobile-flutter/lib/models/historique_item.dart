class HistoriqueItem {
  final String id;
  final String type;
  final String description;
  final DateTime createdAt;

  HistoriqueItem({
    required this.id,
    required this.type,
    required this.description,
    required this.createdAt,
  });

  factory HistoriqueItem.fromJson(Map<String, dynamic> json) => HistoriqueItem(
        id: json['_id'] as String,
        type: json['type'] as String,
        description: json['description'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
