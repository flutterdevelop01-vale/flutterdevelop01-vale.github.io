class Project {
  final String title;
  final String description;
  final List<String> techStack;
  final String? githubUrl;
  final String? liveUrl;
  final String icon; // emoji fallback
  final String? imageAsset; // local image, e.g. assets/images/x.jpg
  final String? imageUrl; // online image (used if no imageAsset)

  const Project({
    required this.title,
    required this.description,
    required this.techStack,
    this.githubUrl,
    this.liveUrl,
    required this.icon,
    this.imageAsset,
    this.imageUrl,
  });
}

final List<Project> projects = [
  Project(
    title: 'Calculator App',
    description:
        'A clean and functional calculator built with Flutter. Supports basic arithmetic operations with a modern, intuitive interface and smooth interactions.',
    techStack: ['Flutter', 'Dart', 'Material Design'],
    githubUrl: 'https://github.com/twesigyepastor6-val/Flutter-applications-',
    icon: '🧮',
    imageAsset: 'assets/images/calculator_icon.jpg',
    // Online alternative (instead of imageAsset):
    // imageUrl: 'https://cdn.pixabay.com/photo/2022/05/08/03/10/calculator-7181192_1280.png',
  ),
  Project(
    title: 'To-Do App',
    description:
        'A productivity-focused task management app. Add, complete, and organize tasks with a simple and elegant user experience. Data persists locally.',
    techStack: ['Flutter', 'Dart', 'Local Storage'],
    githubUrl: 'https://github.com/twesigyepastor6-val/Flutter-applications-',
    icon: '✅',
  ),
  Project(
    title: 'E-Commerce App',
    description:
        'A full-featured e-commerce application with product listings, cart functionality, and a polished shopping experience. Built with scalability in mind.',
    techStack: ['Flutter', 'Dart', 'State Management', 'UI/UX'],
    githubUrl: 'https://github.com/twesigyepastor6-val/Flutter-applications-',
    icon: '🛒',
  ),
];
