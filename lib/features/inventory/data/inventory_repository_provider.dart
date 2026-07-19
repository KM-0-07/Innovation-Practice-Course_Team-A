import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/firebase/firebase_providers.dart';
import '../domain/inventory_repository.dart';
import 'fake_inventory_repository.dart';
import 'firestore_inventory_repository.dart';

part 'inventory_repository_provider.g.dart';

/// Chooses the persistence backend: Firestore when Firebase initialized at
/// startup, otherwise an in-memory fake (keepAlive so items survive tab
/// switches within a session).
@Riverpod(keepAlive: true)
InventoryRepository inventoryRepository(Ref ref) {
  if (ref.watch(firebaseReadyProvider)) {
    return FirestoreInventoryRepository(FirebaseFirestore.instance);
  }
  return FakeInventoryRepository();
}
