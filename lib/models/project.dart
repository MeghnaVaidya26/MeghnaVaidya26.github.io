import 'package:material_ui/material_ui.dart';

class Project {
  final String title, description, status, github, demo;
  final List<String> technologies;
  final IconData icon;
  const Project({required this.title, required this.description, required this.status, required this.technologies, required this.icon, this.github = '', this.demo = ''});
}
