import 'package:material_ui/material_ui.dart';

class SectionFrame extends StatelessWidget {
  final String label, title;
  final Widget child;
  const SectionFrame({
    super.key,
    required this.label,
    required this.title,
    required this.child,
  });
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: text.labelSmall),
          const SizedBox(height: 12),
          Text(title, style: text.headlineLarge),
          const SizedBox(height: 24),
          child,
        ],
      ),
    );
  }
}
