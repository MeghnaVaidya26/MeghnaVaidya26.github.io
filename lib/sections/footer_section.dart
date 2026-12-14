import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 28),
    child: Text(
      '© ${DateTime.now().year} ${PortfolioData.name}. Built with Flutter.',
      textAlign: TextAlign.center,
    ),
  );
}
