import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/dependencies.dart';

void main() {
  runApp(
    App(
      createDependencies: () => Dependencies(
        useDemoData: const bool.fromEnvironment(
          'DEMO_DATA',
          defaultValue: !kReleaseMode,
        ),
      ),
    ),
  );
}
