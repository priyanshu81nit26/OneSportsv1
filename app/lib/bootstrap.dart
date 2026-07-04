import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/environment.dart';

/// Shared entrypoint for all three flavors (docs/14-deployment.md §1-2).
/// `main_{dev,staging,prod}.dart` each call this with their own
/// `DefaultFirebaseOptions.currentPlatform` and [Environment].
Future<void> bootstrap({
  required Environment environment,
  required FirebaseOptions firebaseOptions,
}) async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: firebaseOptions);

  // App Check (docs/06-security-rules.md §3): debug provider off prod so
  // local/dev builds don't need Play Integrity/App Attest wiring yet.
  await FirebaseAppCheck.instance.activate(
    androidProvider:
        environment == Environment.prod ? AndroidProvider.playIntegrity : AndroidProvider.debug,
    appleProvider: environment == Environment.prod ? AppleProvider.appAttest : AppleProvider.debug,
  );

  // Remote Config defaults mirror infra/remote_config.json — keep in sync.
  final remoteConfig = FirebaseRemoteConfig.instance;
  await remoteConfig.setConfigSettings(
    RemoteConfigSettings(
      fetchTimeout: const Duration(minutes: 1),
      minimumFetchInterval: environment == Environment.prod
          ? const Duration(hours: 1)
          : const Duration(minutes: 5),
    ),
  );
  await remoteConfig.setDefaults(const {
    'ff_payments_cash_enabled': true,
    'ff_scoring_offline_outbox': true,
    'ff_search_backend': 'algolia',
    'ff_boost_enabled': true,
    'ff_moderation_auto_hide': true,
    'ff_low_bandwidth_mode_default': false,
    'ff_theme_light_enabled': false,
    'ff_functions_kill_switch': false,
  });

  // Crashlytics: route Flutter framework errors + uncaught async errors.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(environment != Environment.dev);

  runApp(
    ProviderScope(
      overrides: [environmentProvider.overrideWithValue(environment)],
      child: const OneSportsApp(),
    ),
  );
}
