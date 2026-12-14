import 'package:material_ui/material_ui.dart';

import '../widgets/section_frame.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});
  @override
  Widget build(BuildContext context) => SectionFrame(
    label: '01 / ABOUT',
    title: 'Developer. Problem solver.',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Flutter developer with 3+ years of experience and a Bachelor of Engineering in Computer Science. My focus is enterprise applications, responsive interfaces, state management, API integration and testing.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 16),
        Text(
          'Currently expanding my skills in AI and intelligent application development.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    ),
  );
}
