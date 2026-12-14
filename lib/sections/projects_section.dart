import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../widgets/section_frame.dart';
import '../widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  final ValueChanged<String> open;
  const ProjectsSection({super.key, required this.open});
  @override
  Widget build(BuildContext context) => SectionFrame(
    label: '04 / PROJECTS',
    title: 'Selected work',
    child: LayoutBuilder(
      builder: (context, c) {
        final width = c.maxWidth >= 700 ? (c.maxWidth - 24) / 2 : c.maxWidth;
        return Wrap(
          spacing: 24,
          runSpacing: 24,
          children: PortfolioData.projects
              .map(
                (p) => SizedBox(
                  width: width,
                  child: ProjectCard(project: p, open: open),
                ),
              )
              .toList(),
        );
      },
    ),
  );
}
