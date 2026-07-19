import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

// TODO(setup): after running `flutterfire configure`, uncomment the import
// below and pass `options: DefaultFirebaseOptions.currentPlatform` to
// `Firebase.initializeApp`. `lib/firebase_options.dart` is gitignored because
// it contains project keys.
// import '../../firebase_options.dart';

/// Initializes Firebase and reports whether it succeeded.
///
/// Until `flutterfire configure` has been run this throws internally and the
/// app continues with in-memory fallback repositories, so the project builds
/// and runs on a fresh clone with zero Firebase setup.
Future<bool> initializeFirebase() async {
  try {
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
    );
    return true;
  } catch (e) {
    debugPrint('Firebase is not configured yet — using in-memory fallbacks. ($e)');
    return false;
  }
}
