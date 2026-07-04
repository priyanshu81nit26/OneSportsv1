import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'l10n/app_localizations.dart';

/// Root widget. Dark-only in V1 — [OSThemeBuilder.buildLightTheme] exists so
/// enabling the theme later is a config flip, not a rewrite (ADR-008).
class OneSportsApp extends ConsumerWidget {
  const OneSportsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'ONESPORTS',
      debugShowCheckedModeBanner: false,
      theme: OSThemeBuilder.buildDarkTheme(),
      darkTheme: OSThemeBuilder.buildDarkTheme(),
      themeMode: ThemeMode.dark,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
