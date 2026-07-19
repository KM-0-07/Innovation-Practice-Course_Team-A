import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/error/app_exception.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';

/// Firestore-backed implementation.
///
/// TODO(auth): once Firebase Auth sign-in lands, scope the collection per
/// user (`users/{uid}/inventory`) and add matching security rules.
class FirestoreInventoryRepository implements InventoryRepository {
  FirestoreInventoryRepository(FirebaseFirestore firestore)
      : _collection = firestore.collection('inventory').withConverter(
              fromFirestore: (snapshot, _) =>
                  InventoryItem.fromJson({...?snapshot.data(), 'id': snapshot.id}),
              toFirestore: (item, _) => item.toJson()..remove('id'),
            );

  final CollectionReference<InventoryItem> _collection;

  @override
  Stream<List<InventoryItem>> watchItems() {
    return _collection
        .orderBy('expiresOn')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList())
        .handleError((Object e) {
      throw ApiException(detail: '在庫データの取得に失敗しました。', cause: e);
    });
  }

  @override
  Future<void> upsert(InventoryItem item) async {
    try {
      await _collection.doc(item.id).set(item);
    } on FirebaseException catch (e) {
      throw ApiException(detail: '在庫の保存に失敗しました。', cause: e);
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await _collection.doc(id).delete();
    } on FirebaseException catch (e) {
      throw ApiException(detail: '在庫の削除に失敗しました。', cause: e);
    }
  }
}
