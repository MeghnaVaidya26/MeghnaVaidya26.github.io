import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
class ProjectCard extends StatefulWidget {
  final Project project;
  final ValueChanged<String> open;
  const ProjectCard({super.key, required this.project, required this.open});
  @override
  State<ProjectCard> createState() => _ProjectCardState();
}
class _ProjectCardState extends State<ProjectCard> {
  bool hover = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); final c = theme.colorScheme; final p = widget.project;
    return MouseRegion(onEnter: (_) => setState(() => hover = true), onExit: (_) => setState(() => hover = false), child: AnimatedContainer(duration: const Duration(milliseconds: 180), padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: hover ? c.primary : c.outlineVariant)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(height: 110, width: double.infinity, decoration: BoxDecoration(color: c.primary.withAlpha(24), borderRadius: BorderRadius.circular(12)), child: Icon(p.icon, size: 52, color: c.primary)), const SizedBox(height: 18), Text(p.status, style: theme.textTheme.labelSmall), const SizedBox(height: 8), Text(p.title, style: theme.textTheme.titleLarge), const SizedBox(height: 12), Text(p.description), const SizedBox(height: 16), Wrap(spacing: 8, runSpacing: 8, children: p.technologies.map((s) => Chip(label: Text(s))).toList()),
      if (p.github.isNotEmpty || p.demo.isNotEmpty) ...[const SizedBox(height: 12), Wrap(spacing: 8, runSpacing: 8, children: [if (p.github.isNotEmpty) OutlinedButton(onPressed: () => widget.open(p.github), child: const Text('Source code')), if (p.demo.isNotEmpty) FilledButton(onPressed: () => widget.open(p.demo), child: const Text('Live demo'))])]
    ])));
  }
}
