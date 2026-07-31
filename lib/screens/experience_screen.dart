import 'package:flutter/material.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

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
              // Screen Title
              const Text(
                'Experience',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),

              // Subtitle Bio Text
              const Text(
                'A timeline, not a list — you can see the dev track and the HR track running side by side.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 28),

              // Timeline List items
              _buildTimelineItem(
                date: 'May 2025 – Feb 2026',
                title: 'HR · IFBC',
                description:
                    'Employee records, payroll support, Asana-based task tracking · remote, US',
                dotColor: const Color(0xFFF97316), // Orange Dot
                isLast: false,
              ),
              _buildTimelineItem(
                date: 'Oct 2024 – Jan 2025',
                title: 'Flutter team lead · GDG x CUI',
                description:
                    'Led dev team, ran Agile sprints, coordinated devs/designers/testers',
                dotColor: const Color(0xFF3B82F6), // Blue Dot
                isLast: false,
              ),
              _buildTimelineItem(
                date: 'Jul 2024 – Oct 2024',
                title: 'Flutter intern · Bytewise',
                description:
                    'Cross-platform apps, Provider state mgmt, REST APIs',
                dotColor: const Color(0xFF3B82F6), // Blue Dot
                isLast: false,
              ),
              _buildTimelineItem(
                date: 'Feb 2025 – present',
                title: 'HR intern · Pixact Designs',
                description:
                    'Onboarding, intern engagement, weekly performance reports',
                dotColor: const Color(0xFFF97316), // Orange Dot
                isLast: true, // Stops vertical line at bottom item
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget to build a single item in the custom timeline
  Widget _buildTimelineItem({
    required String date,
    required String title,
    required String description,
    required Color dotColor,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline Indicator Column (Dot + Connecting Line)
          SizedBox(
            width: 20,
            child: Column(
              children: [
                const SizedBox(height: 4),
                // Outer ring / filled dot
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                // Vertical connecting line
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      color: const Color(0xFFE2E8F0),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Content Details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF94A3B8),
                      fontWeight: FontWeight.w500,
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
}