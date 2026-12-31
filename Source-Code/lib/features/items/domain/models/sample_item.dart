/// Immutable domain model representing a trackable item.
class SampleItem {
  const SampleItem({
    required this.id,
    required this.title,
    required this.createdAt,
    this.description = '',
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;

  SampleItem copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return SampleItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SampleItem &&
            other.id == id &&
            other.title == title &&
            other.description == description &&
            other.isCompleted == isCompleted &&
            other.createdAt == createdAt);
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, isCompleted, createdAt);
}
