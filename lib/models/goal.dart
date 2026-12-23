class Goal {
  final String id;
  final String title;
  final String description;
  final String status;
  final int createdAt;
  final int updatedAt;

  const Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt
  });

  Map<String, Object?> toMap() {
    return {
      'id': id, 
      'title': title, 
      'description': description,
      'status': status,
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
      'status: $status,'
      'created_at: $createdAt,'
      'updated_at: $updatedAt}';
  }
}