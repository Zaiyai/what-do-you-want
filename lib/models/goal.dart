class Goal {
  final int id;
  final String title;
  final int description;
  final DateTime dateCreated;
  final DateTime dateUpdated;

  const Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.dateCreated,
    required this.dateUpdated
  });
}