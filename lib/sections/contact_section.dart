import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../widgets/section_frame.dart';

class ContactSection extends StatelessWidget {
  final ValueChanged<String> open;
  const ContactSection({super.key, required this.open});
  @override
  Widget build(BuildContext context) => SectionFrame(
    label: '05 / CONTACT',
    title: "Let's work together.",
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Interested in connecting with developers, recruiters and innovative teams.',
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: PortfolioData.email.isEmpty
                  ? null
                  : () => open('mailto:${PortfolioData.email}'),
              icon: const Icon(Icons.email_outlined),
              label: const Text('Email me'),
            ),
            OutlinedButton(
              onPressed: PortfolioData.github.isEmpty
                  ? null
                  : () => open(PortfolioData.github),
              child: const Text('GitHub'),
            ),
            OutlinedButton(
              onPressed: PortfolioData.linkedin.isEmpty
                  ? null
                  : () => open(PortfolioData.linkedin),
              child: const Text('LinkedIn'),
            ),
          ],
        ),
      ],
    ),
  );
}
