import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/inventory_repository_provider.dart';
import '../domain/inventory_item.dart';

part 'inventory_view_model.g.dart';

/// ViewModel: streams the item list; mutations delegate to the repository
/// and let `AppException`s propagate to the caller for SnackBar display.
@riverpod
class InventoryViewModel extends _$InventoryViewModel {
  @override
  Stream<List<InventoryItem>> build() =>
      ref.watch(inventoryRepositoryProvider).watchItems();

  Future<void> addItem({
    required String name,
    required double quantity,
    required String unit,
    DateTime? expiresOn,
  }) {
    final item = InventoryItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      quantity: quantity,
      unit: unit,
      expiresOn: expiresOn,
    );
    return ref.read(inventoryRepositoryProvider).upsert(item);
  }

  Future<void> deleteItem(String id) =>
      ref.read(inventoryRepositoryProvider).delete(id);
}
