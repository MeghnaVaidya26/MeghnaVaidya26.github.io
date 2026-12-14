import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/portfolio_data.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/experience_section.dart';
import '../sections/skills_section.dart';
import '../sections/projects_section.dart';
import '../sections/contact_section.dart';
import '../sections/footer_section.dart';

class PortfolioScreen extends StatefulWidget {
  final bool dark;
  final VoidCallback toggleTheme;
  const PortfolioScreen({
    super.key,
    required this.dark,
    required this.toggleTheme,
  });
  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final keys = {
    for (final name in [
      'Home',
      'About',
      'Experience',
      'Skills',
      'Projects',
      'Contact',
    ])
      name: GlobalKey(),
  };
  void scrollTo(String name) {
    final target = keys[name]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  Future<void> open(String value) async {
    try {
      final uri = Uri.base.resolve(value);
      if (!await launchUrl(uri, webOnlyWindowName: '_blank')) {
        throw Exception('Link failed');
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Unable to open link.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 850;
    return Scaffold(
      appBar: AppBar(
        title: TextButton(
          onPressed: () => scrollTo('Home'),
          child: Text(
            'MD.',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
        ),
        actions: [
          if (!mobile)
            ...keys.keys.map(
              (name) => TextButton(
                onPressed: () => scrollTo(name),
                child: Text(name),
              ),
            ),
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: widget.toggleTheme,
            icon: Icon(
              widget.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
          if (mobile)
            PopupMenuButton<String>(
              tooltip: 'Navigation',
              onSelected: scrollTo,
              itemBuilder: (_) => keys.keys
                  .map((name) => PopupMenuItem(value: name, child: Text(name)))
                  .toList(),
            ),
          const SizedBox(width: 12),
        ],
      ),
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: mobile ? 24 : 64),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HeroSection(
                      key: keys['Home'],
                      projects: () => scrollTo('Projects'),
                      resume: () => open(PortfolioData.resume),
                    ),
                    const Divider(),
                    AboutSection(key: keys['About']),
                    const Divider(),
                    ExperienceSection(key: keys['Experience']),
                    const Divider(),
                    SkillsSection(key: keys['Skills']),
                    const Divider(),
                    ProjectsSection(key: keys['Projects'], open: open),
                    const Divider(),
                    ContactSection(key: keys['Contact'], open: open),
                    const Divider(),
                    const FooterSection(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
