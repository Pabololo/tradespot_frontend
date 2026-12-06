import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/feature_placeholder.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholder(
      icon: Icons.account_balance_wallet_outlined,
      title: 'Cartera',
      description: 'Aquí irá la vista de cartera.',
    );
  }
}
