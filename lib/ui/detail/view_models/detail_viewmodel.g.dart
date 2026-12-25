// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Family ViewModel demonstrating Riverpod Generator's parameterized
/// `autoDispose` async notifier (`detailViewModelProvider(id)`).

@ProviderFor(DetailViewModel)
final detailViewModelProvider = DetailViewModelFamily._();

/// Family ViewModel demonstrating Riverpod Generator's parameterized
/// `autoDispose` async notifier (`detailViewModelProvider(id)`).
final class DetailViewModelProvider
    extends $AsyncNotifierProvider<DetailViewModel, Item> {
  /// Family ViewModel demonstrating Riverpod Generator's parameterized
  /// `autoDispose` async notifier (`detailViewModelProvider(id)`).
  DetailViewModelProvider._({
    required DetailViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'detailViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$detailViewModelHash();

  @override
  String toString() {
    return r'detailViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DetailViewModel create() => DetailViewModel();

  @override
  bool operator ==(Object other) {
    return other is DetailViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$detailViewModelHash() => r'45621ce4a2dde6edeb382bffb6481ef2f2cceacc';

/// Family ViewModel demonstrating Riverpod Generator's parameterized
/// `autoDispose` async notifier (`detailViewModelProvider(id)`).

final class DetailViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          DetailViewModel,
          AsyncValue<Item>,
          Item,
          FutureOr<Item>,
          String
        > {
  DetailViewModelFamily._()
    : super(
        retry: null,
        name: r'detailViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Family ViewModel demonstrating Riverpod Generator's parameterized
  /// `autoDispose` async notifier (`detailViewModelProvider(id)`).

  DetailViewModelProvider call(String id) =>
      DetailViewModelProvider._(argument: id, from: this);

  @override
  String toString() => r'detailViewModelProvider';
}

/// Family ViewModel demonstrating Riverpod Generator's parameterized
/// `autoDispose` async notifier (`detailViewModelProvider(id)`).

abstract class _$DetailViewModel extends $AsyncNotifier<Item> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  FutureOr<Item> build(String id);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Item>, Item>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Item>, Item>,
              AsyncValue<Item>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
