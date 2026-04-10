import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final startupState = await _initializeFirebase();
  runApp(MyApp(startupState: startupState));
}

Future<AppStartupState> _initializeFirebase() async {
  if (!_supportsConfiguredFirebasePlatform) {
    return const AppStartupState.unsupportedPlatform();
  }

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    return const AppStartupState.ready();
  } catch (error) {
    return AppStartupState.failure(error.toString());
  }
}

bool get _supportsConfiguredFirebasePlatform {
  if (kIsWeb) {
    return true;
  }

  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
    case TargetPlatform.iOS:
      return true;
    case TargetPlatform.macOS:
    case TargetPlatform.windows:
    case TargetPlatform.linux:
      return false;
    case TargetPlatform.fuchsia:
      // TODO: Handle this case.
      throw UnimplementedError();
  }
}
