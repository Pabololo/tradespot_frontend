import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import 'app_shell.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TradeSpot',
      theme: AppTheme.light,
      home: const AppShell(),
    );
  }
}
