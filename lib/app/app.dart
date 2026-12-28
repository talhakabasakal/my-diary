import 'package:material_ui/material_ui.dart';

import '../core/localization.dart';
import '../l10n/app_localizations.dart';
import 'dependencies.dart';
import 'router.dart';
import 'theme.dart';

class App extends StatefulWidget {
  const App({super.key, required this.createDependencies});

  final Dependencies Function() createDependencies;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final _dependencies = widget.createDependencies();
  late final _router = createRouter(_dependencies);

  @override
  void dispose() {
    _router.dispose();
    _dependencies.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _dependencies.settings,
    builder: (context, _) {
      final settings = _dependencies.settings.settings;
      return MaterialApp.router(
        onGenerateTitle: (context) => context.l10n.appTitle,
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: settings.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
        locale: switch (settings.languageCode) {
          final code? => Locale(code),
          null => null,
        },
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        routerConfig: _router,
      );
    },
  );
}
