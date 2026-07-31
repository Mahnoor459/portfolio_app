class ProjectModel {
  final String id;
  final String title;
  final String description;
  final List<String> tags;
  final String? githubUrl; // Added optional githubUrl parameter

  ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.tags,
    this.githubUrl,
  });

  factory ProjectModel.fromFirestore(String id, Map<String, dynamic> data) {
    return ProjectModel(
      id: id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      tags: List<String>.from(data['tags'] ?? []),
      githubUrl: data['githubUrl'], // Extracting from Firestore
    );
  }
}