import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hat_bazar/app/hat_bazar_app.dart';
import 'package:hat_bazar/firebase_options.dart';

// 1. Firebase set up
// 2. Crashlytics set up
// 3. Analytics Set up
// 4. Provider set up
// 5. lLocalization set up
// 6. Architecture Design
// 7. Theming set up

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();

  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const HatBazarApp(
  ));
}