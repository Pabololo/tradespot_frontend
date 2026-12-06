import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/feature_placeholder.dart';

class MarketsScreen extends StatelessWidget {
  const MarketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholder(
      icon: Icons.show_chart,
      title: 'Mercados',
      description: 'Aquí irá la vista de mercados.',
    );
  }
}
