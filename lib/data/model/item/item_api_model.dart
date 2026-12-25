import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:flutter/foundation.dart';

/// API Data Transfer Object (DTO) for [Item].
///
/// Kept in the data layer so JSON serialization details never leak into the
/// domain or UI layers.
@immutable
final class ItemApiModel {
  const ItemApiModel({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  factory ItemApiModel.fromJson(Map<String, Object?> json) {
    return ItemApiModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isCompleted: json['is_completed'] as bool? ?? false,
    );
  }

  factory ItemApiModel.fromDomain(Item item) {
    return ItemApiModel(
      id: item.id,
      title: item.title,
      description: item.description,
      isCompleted: item.isCompleted,
    );
  }

  final String id;
  final String title;
  final String description;
  final bool isCompleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'is_completed': isCompleted,
  };

  Item toDomain() {
    return Item(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted,
    );
  }
}
