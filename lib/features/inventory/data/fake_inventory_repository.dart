import 'dart:async';

import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';

/// In-memory implementation used while Firebase is not configured.
/// Data is lost on restart — a banner in the UI makes this visible.
class FakeInventoryRepository implements InventoryRepository {
  FakeInventoryRepository({List<InventoryItem>? seed})
      : _items = [...?seed];

  final List<InventoryItem> _items;
  final _changes = StreamController<List<InventoryItem>>.broadcast();

  List<InventoryItem> get _snapshot => List.unmodifiable(_items);

  @override
  Stream<List<InventoryItem>> watchItems() {
    return Stream.multi((controller) {
      controller.add(_snapshot);
      final subscription = _changes.stream.listen(
        controller.add,
        onError: controller.addError,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  @override
  Future<void> upsert(InventoryItem item) async {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items[index] = item;
    } else {
      _items.add(item);
    }
    _changes.add(_snapshot);
  }

  @override
  Future<void> delete(String id) async {
    _items.removeWhere((item) => item.id == id);
    _changes.add(_snapshot);
  }
}
