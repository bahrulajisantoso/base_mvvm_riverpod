import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/domain/models/user/user.dart';
import 'package:base_mvvm_riverpod/domain/use_cases/toggle_item_use_case.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_viewmodel.g.dart';

/// Immutable UI state for [HomeViewModel].
@immutable
final class HomeState {
  const HomeState({
    required this.items,
    required this.user,
  });

  final List<Item> items;
  final User? user;

  /// Derived property — computed on read rather than stored.
  int get completedCount => items.where((item) => item.isCompleted).length;

  HomeState copyWith({
    List<Item>? items,
    User? user,
  }) {
    return HomeState(
      items: items ?? this.items,
      user: user ?? this.user,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomeState &&
          runtimeType == other.runtimeType &&
          listEquals(items, other.items) &&
          user == other.user;

  @override
  int get hashCode => Object.hash(Object.hashAll(items), user);
}

/// ViewModel for the Home screen, generated with `riverpod_generator`.
@riverpod
class HomeViewModel extends _$HomeViewModel {
  @override
  Future<HomeState> build() async {
    final itemRepository = ref.watch(itemRepositoryProvider);
    final authRepository = ref.watch(authRepositoryProvider);

    final result = await itemRepository.getItems();
    return switch (result) {
      Ok<List<Item>>(:final value) => HomeState(
        items: value,
        user: authRepository.currentUser,
      ),
      Error<List<Item>>(:final error) => throw error,
    };
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<Result<Item>> createItem({
    required String title,
    required String description,
  }) async {
    final result = await ref
        .read(itemRepositoryProvider)
        .createItem(title: title, description: description);

    if (!ref.mounted) return result;

    if (result case Ok<Item>(:final value)) {
      final current = state.value;
      if (current != null) {
        state = AsyncData(
          current.copyWith(items: [value, ...current.items]),
        );
      }
    }
    return result;
  }

  Future<Result<Item>> toggleItem(String id) async {
    final result = await ref.read(toggleItemUseCaseProvider).call(id);

    if (!ref.mounted) return result;

    if (result case Ok<Item>(:final value)) {
      final current = state.value;
      if (current != null) {
        final updatedItems = current.items
            .map((item) => item.id == id ? value : item)
            .toList(growable: false);
        state = AsyncData(current.copyWith(items: updatedItems));
      }
    }
    return result;
  }

  Future<Result<void>> deleteItem(String id) async {
    final result = await ref.read(itemRepositoryProvider).deleteItem(id);

    if (!ref.mounted) return result;

    if (result is Ok<void>) {
      final current = state.value;
      if (current != null) {
        final updatedItems = current.items
            .where((item) => item.id != id)
            .toList(growable: false);
        state = AsyncData(current.copyWith(items: updatedItems));
      }
    }
    return result;
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
  }
}
