import 'package:flutter/foundation.dart';

/// Domain model representing a sample item displayed in the app.
@immutable
final class Item {
  const Item({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final String description;
  final bool isCompleted;

  Item copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
  }) {
    return Item(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Item &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          isCompleted == other.isCompleted;

  @override
  int get hashCode => Object.hash(id, title, description, isCompleted);

  @override
  String toString() =>
      'Item(id: $id, title: $title, isCompleted: $isCompleted)';
}
