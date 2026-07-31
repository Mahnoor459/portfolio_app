import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:url_launcher/url_launcher.dart';
import '../stores/project_store.dart';
import '../models/project_model.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  late final ProjectStore projectStore;

  // Fallback items if Firestore is loading/empty
  final List<ProjectModel> _fallbackProjects = [
    ProjectModel(
      id: '1',
      title: 'This portfolio app',
      description:
          'The app these mockups belong to — self-authored, ongoing.',
      tags: ['Flutter', 'Dart'],
      githubUrl: '',
    ),
    ProjectModel(
      id: '2',
      title: 'Spice Street',
      description:
          'Food ordering & confirmation mobile app built during semester project with custom UI components.',
      tags: ['Flutter', 'Dart', 'UI Design'],
      githubUrl: 'https://github.com/Mahnoor459/spice_street1',
    ),
    ProjectModel(
      id: '3',
      title: 'Bytewise internship app',
      description:
          'Cross-platform app, Provider state, REST integration.',
      tags: ['Provider', 'REST'],
      githubUrl: '',
    ),
  ];

  @override
  void initState() {
    super.initState();
    projectStore = ProjectStore();
    projectStore.fetchProjects();
  }

  Future<void> _launchURL(String? urlString) async {
    if (urlString == null || urlString.trim().isEmpty) return;
    final Uri url = Uri.parse(urlString.trim());
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --------------------------------------------------
              // SECTION 1: EXPERIENCE (TIMELINE)
              // --------------------------------------------------
              const Text(
                'Experience',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'A timeline, not a list — you can see the dev track and the HR track running side by side.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 24),

              // Experience Timeline Items
              _buildTimelineItem(
                color: const Color(0xFFF97316), // Orange
                date: 'May 2025 – Feb 2026',
                title: 'HR · IFBC',
                description:
                    'Employee records, payroll support, Asana-based task tracking · remote, US',
              ),
              _buildTimelineItem(
                color: const Color(0xFF0EA5E9), // Cyan Blue
                date: 'Oct 2024 – Jan 2025',
                title: 'Flutter team lead · GDG x CUI',
                description:
                    'Led dev team, ran Agile sprints, coordinated devs/designers/testers',
              ),
              _buildTimelineItem(
                color: const Color(0xFF0EA5E9), // Cyan Blue
                date: 'Jul 2024 – Oct 2024',
                title: 'Flutter intern · Bytewise',
                description:
                    'Cross-platform apps, Provider state mgmt, REST APIs',
              ),
              _buildTimelineItem(
                color: const Color(0xFFF97316), // Orange
                date: 'Feb 2025 – present',
                title: 'HR intern · Pixact Designs',
                description:
                    'Onboarding, intern engagement, weekly performance reports',
                isLast: true,
              ),

              const SizedBox(height: 36),
              const Divider(color: Color(0xFFE2E8F0)),
              const SizedBox(height: 24),

              // --------------------------------------------------
              // SECTION 2: WORK / PROJECTS
              // --------------------------------------------------
              const Text(
                'Work',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Swap these placeholders for real case studies as you ship them.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 24),

              // Dynamic Projects Observer
              Observer(
                builder: (_) {
                  if (projectStore.isLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: CircularProgressIndicator(
                          color: Color(0xFF0F141C),
                        ),
                      ),
                    );
                  }

                  final displayProjects = projectStore.projects.isNotEmpty
                      ? projectStore.projects
                      : _fallbackProjects;

                  return Column(
                    children: displayProjects.map((project) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: _buildProjectCard(
                          title: project.title,
                          description: project.description,
                          tags: project.tags,
                          githubUrl: project.githubUrl,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Timeline UI Builder Helper
  Widget _buildTimelineItem({
    required Color color,
    required String date,
    required String title,
    required String description,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Line & Dot Column
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: const Color(0xFFE2E8F0),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),

          // Content Box
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Project Card UI Builder Helper
  Widget _buildProjectCard({
    required String title,
    required String description,
    required List<String> tags,
    String? githubUrl,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              if (githubUrl != null && githubUrl.isNotEmpty)
                InkWell(
                  onTap: () => _launchURL(githubUrl),
                  child: const Icon(
                    Icons.north_east_rounded,
                    size: 18,
                    color: Color(0xFF6B7280),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags.map((tag) => _buildTagChip(tag)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTagChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 12,
          color: Color(0xFF334155),
        ),
      ),
    );
  }
}