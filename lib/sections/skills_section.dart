import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../widgets/section_frame.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});
  @override
  Widget build(BuildContext context) => SectionFrame(
    label: '03 / SKILLS',
    title: 'My technical toolkit',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Professional skills',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: PortfolioData.skills
              .map((s) => Chip(label: Text(s)))
              .toList(),
        ),
        const SizedBox(height: 28),
        Text(
          'Currently learning',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: PortfolioData.learning
              .map((s) => Chip(label: Text(s)))
              .toList(),
        ),
      ],
    ),
  );
}
