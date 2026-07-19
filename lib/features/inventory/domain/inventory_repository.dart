import 'inventory_item.dart';

/// Persistence boundary for pantry items.
///
/// Implementations: Firestore (once `flutterfire configure` is run) and an
/// in-memory fake used until then and in tests. The active one is chosen in
/// `inventory_repository_provider.dart`.
abstract interface class InventoryRepository {
  /// Emits the current item list immediately on listen, then on every change.
  Stream<List<InventoryItem>> watchItems();

  /// Adds or updates [item] (matched by `id`).
  Future<void> upsert(InventoryItem item);

  Future<void> delete(String id);
}
