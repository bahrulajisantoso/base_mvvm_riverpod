// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'toggle_item_use_case.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(toggleItemUseCase)
final toggleItemUseCaseProvider = ToggleItemUseCaseProvider._();

final class ToggleItemUseCaseProvider
    extends
        $FunctionalProvider<
          ToggleItemUseCase,
          ToggleItemUseCase,
          ToggleItemUseCase
        >
    with $Provider<ToggleItemUseCase> {
  ToggleItemUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toggleItemUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toggleItemUseCaseHash();

  @$internal
  @override
  $ProviderElement<ToggleItemUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ToggleItemUseCase create(Ref ref) {
    return toggleItemUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ToggleItemUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ToggleItemUseCase>(value),
    );
  }
}

String _$toggleItemUseCaseHash() => r'899eb6407f9946ff5053bdbb0201b86dee32fd36';
