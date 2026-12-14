import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
class PortfolioData {
  static const name = 'Meghna Dave';
  static const email = 'vaidyameghna26@gmail.com';
  static const github = 'https://github.com/MeghnaVaidya26';
  static const linkedin = '';
  static const resume = 'assets/resume/Meghna_Dave.pdf'; // Set to resume.pdf after adding web/resume.pdf.
  static const skills = ['Flutter', 'Dart', 'iOS', 'Android', 'Flutter Web', 'Provider', 'ChangeNotifier', 'GetIt', 'REST APIs', 'Git', 'Mockito', 'Widget testing'];
  static const learning = ['AI', 'Python', 'FastAPI', 'Azure OpenAI', 'MCP', 'RAG'];
  static const projects = [
    Project(title: 'AI IT Support Assistant', description: 'Ticket analysis, documentation search, troubleshooting and PowerShell generation.', status: 'Planned project', technologies: ['Flutter', 'Azure OpenAI', 'MCP'], icon: Icons.smart_toy_outlined),
    Project(title: 'Enterprise Flutter Application', description: 'Complex forms, document management, search components, responsive layouts and automated testing.', status: 'Professional experience', technologies: ['Flutter', 'Provider', 'Mockito'], icon: Icons.business_outlined),
    Project(title: 'AI Document Assistant', description: 'Explore document summarization and question answering using retrieval-augmented generation.', status: 'Planned project', technologies: ['Flutter', 'RAG'], icon: Icons.description_outlined),
    Project(title: 'Smart Baby Tracker', description: 'A concept for tracking feeding, sleep and growth.', status: 'Planned project', technologies: ['Flutter', 'Firebase'], icon: Icons.child_care),
  ];
}
