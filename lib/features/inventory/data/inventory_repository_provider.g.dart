// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Chooses the persistence backend: Firestore when Firebase initialized at
/// startup, otherwise an in-memory fake (keepAlive so items survive tab
/// switches within a session).

@ProviderFor(inventoryRepository)
final inventoryRepositoryProvider = InventoryRepositoryProvider._();

/// Chooses the persistence backend: Firestore when Firebase initialized at
/// startup, otherwise an in-memory fake (keepAlive so items survive tab
/// switches within a session).

final class InventoryRepositoryProvider
    extends
        $FunctionalProvider<
          InventoryRepository,
          InventoryRepository,
          InventoryRepository
        >
    with $Provider<InventoryRepository> {
  /// Chooses the persistence backend: Firestore when Firebase initialized at
  /// startup, otherwise an in-memory fake (keepAlive so items survive tab
  /// switches within a session).
  InventoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<InventoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRepository create(Ref ref) {
    return inventoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRepository>(value),
    );
  }
}

String _$inventoryRepositoryHash() =>
    r'df1e222bf8d5658d0e155aba1b7756ab3bac7ff0';
