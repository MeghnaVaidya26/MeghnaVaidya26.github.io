import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback projects, resume;
  const HeroSection({super.key, required this.projects, required this.resume});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final mobile = constraints.maxWidth < 700;
        final intro = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("HELLO, I'M", style: t.textTheme.labelSmall),
            const SizedBox(height: 18),
            Text(
              '${PortfolioData.name}.',
              style: mobile
                  ? t.textTheme.displaySmall
                  : t.textTheme.displayLarge,
            ),
            const SizedBox(height: 12),
            Text('Flutter Developer', style: t.textTheme.headlineSmall),
            const SizedBox(height: 20),
            Text(
              'Building scalable cross-platform applications. Exploring AI-powered application development.',
              style: t.textTheme.bodyLarge,
            ),
            const SizedBox(height: 28),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  onPressed: projects,
                  child: const Text('Explore my work'),
                ),
                OutlinedButton(
                  onPressed: PortfolioData.resume.isEmpty ? null : resume,
                  child: const Text('View résumé'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Ontario, Canada'),
          ],
        );
        final art = Container(
          width: mobile ? 150 : 240,
          height: mobile ? 150 : 240,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: t.colorScheme.primary.withAlpha(20),
            border: Border.all(color: t.colorScheme.primary),
          ),
          child: Icon(
            Icons.code,
            size: mobile ? 75 : 110,
            color: t.colorScheme.primary,
          ),
        );
        return Padding(
          padding: EdgeInsets.symmetric(vertical: mobile ? 48 : 100),
          child: mobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                 //   Center(child: art),
                  //  const SizedBox(height: 32),
                    intro,
                  ],
                )
              : Row(
                  children: [
                    Expanded(child: intro),
                    const SizedBox(width: 40),
                   // art,
                  ],
                ),
        );
      },
    );
  }
}
