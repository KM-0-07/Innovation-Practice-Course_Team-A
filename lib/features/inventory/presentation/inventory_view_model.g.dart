// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ViewModel: streams the item list; mutations delegate to the repository
/// and let `AppException`s propagate to the caller for SnackBar display.

@ProviderFor(InventoryViewModel)
final inventoryViewModelProvider = InventoryViewModelProvider._();

/// ViewModel: streams the item list; mutations delegate to the repository
/// and let `AppException`s propagate to the caller for SnackBar display.
final class InventoryViewModelProvider
    extends $StreamNotifierProvider<InventoryViewModel, List<InventoryItem>> {
  /// ViewModel: streams the item list; mutations delegate to the repository
  /// and let `AppException`s propagate to the caller for SnackBar display.
  InventoryViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryViewModelHash();

  @$internal
  @override
  InventoryViewModel create() => InventoryViewModel();
}

String _$inventoryViewModelHash() =>
    r'2eba169fc1831a52bb83c5c465a7eb0c47417d51';

/// ViewModel: streams the item list; mutations delegate to the repository
/// and let `AppException`s propagate to the caller for SnackBar display.

abstract class _$InventoryViewModel
    extends $StreamNotifier<List<InventoryItem>> {
  Stream<List<InventoryItem>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<InventoryItem>>, List<InventoryItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<InventoryItem>>, List<InventoryItem>>,
              AsyncValue<List<InventoryItem>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
