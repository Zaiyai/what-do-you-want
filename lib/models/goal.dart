class Goal {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt
  });

  Map<String, Object?> toMap() {
    return {
      'id': id, 
      'title': title, 
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt
    };
  }

  @override
  String toString() {
    return 
    'Goal{'
      'id: $id,'
      'title: $title,'
      'description: $description,'
      'created_at: $createdAt,'
      'updated_at: $updatedAt}';
  }
}