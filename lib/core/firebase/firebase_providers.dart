import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase_providers.g.dart';

/// Whether `Firebase.initializeApp` succeeded at startup.
///
/// Overridden with the real result in `main()`; the `false` default keeps
/// widget tests and un-configured checkouts on the in-memory fallbacks.
@Riverpod(keepAlive: true)
bool firebaseReady(Ref ref) => false;
