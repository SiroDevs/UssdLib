// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../../l10n/gen/app_localizations.dart';

// Minimal app shown when startup fails before the real UI can run
class StartupFailureApp extends StatelessWidget {
  const StartupFailureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(child: Text(AppLocalizations.of(context)!.startupFailure)),
        ),
      ),
    );
  }
}
