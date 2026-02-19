
class Album {
  final int id;
  final String name;
  final String description;
  final bool isActive;
  final String createdAt, updatedAt;


  const Album({required this.id, required this.name, required this.description, required this.isActive, required this.createdAt, required this.updatedAt});

  factory Album.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'id': int id, 'name': String name, 'description': String description, 'isActive': bool isActive, 'createdAt': String createdAt, 'updatedAt': String updatedAt } => Album(
        id: id,
        name: name,
        description: description,
        isActive: isActive,
        createdAt: createdAt,
        updatedAt: updatedAt
      ),
      _ => throw const FormatException('Failed to load album.'),
    };
  }
}