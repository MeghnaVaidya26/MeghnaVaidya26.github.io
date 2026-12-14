import 'package:material_ui/material_ui.dart';

import '../widgets/section_frame.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});
  @override
  Widget build(BuildContext context) => const SectionFrame(
    label: '02 / EXPERIENCE',
    title: 'Professional journey',
    child: Column(
      children: [
        _Experience(
          role: 'Flutter Developer — AppStudio Inc.',
          dates: 'October 2023 – Present (verify dates)',
          details: 'Enterprise Flutter web and iOS development, complex forms, reusable widgets, Provider, API integration and automated tests.',
        ),
        SizedBox(height: 16),
        _Experience(
          role: 'Mobile Application Developer — Aipxperts',
          dates: 'August 2020 – November 2022',
          details: 'Cross-platform mobile development, reusable UI, API integration and application maintenance.',
        ),
      ],
    ),
  );
}

class _Experience extends StatelessWidget {
  final String role, dates, details;
  const _Experience({
    required this.role,
    required this.dates,
    required this.details,
  });
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: t.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dates, style: t.textTheme.labelSmall),
          const SizedBox(height: 10),
          Text(role, style: t.textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(details),
        ],
      ),
    );
  }
}
