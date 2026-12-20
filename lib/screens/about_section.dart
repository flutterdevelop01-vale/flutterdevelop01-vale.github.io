import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: isMobile ? 48 : 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'About Me',
            subtitle: 'A bit about who I am and what I do',
          ),
          const SizedBox(height: 40),
          isMobile
              ? _buildMobileContent(context)
              : _buildDesktopContent(context),
        ],
      ),
    );
  }

  Widget _buildDesktopContent(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: _bioText(context)),
        const SizedBox(width: 48),
        Expanded(flex: 2, child: _skillsGrid(context)),
      ],
    );
  }

  Widget _buildMobileContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _bioText(context),
        const SizedBox(height: 40),
        _skillsGrid(context),
      ],
    );
  }

  Widget _bioText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'I\'m a Flutter developer focused on building clean, reliable, and user-friendly applications. I enjoy turning ideas into polished products that feel fast and intuitive.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.8,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
              ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
        const SizedBox(height: 20),
        Text(
          'Whether it\'s a simple utility app or a more complex product, I care about writing maintainable code, good UI/UX, and delivering real value. I\'m constantly learning and improving my craft.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.8,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
              ),
        )
            .animate()
            .fadeIn(delay: 100.ms, duration: 500.ms)
            .slideY(begin: 0.1, end: 0),
        const SizedBox(height: 20),
        Text(
          'Currently open to freelance opportunities, collaborations, and interesting projects.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.8,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.primary,
              ),
        )
            .animate()
            .fadeIn(delay: 200.ms, duration: 500.ms)
            .slideY(begin: 0.1, end: 0),
      ],
    );
  }

  Widget _skillsGrid(BuildContext context) {
    final skills = [
      _SkillItem(icon: FontAwesomeIcons.flutter, label: 'Flutter'),
      _SkillItem(icon: FontAwesomeIcons.dartLang, label: 'Dart'),
      _SkillItem(icon: FontAwesomeIcons.paintbrush, label: 'UI/UX'),
      _SkillItem(icon: FontAwesomeIcons.database, label: 'Local Storage'),
      _SkillItem(icon: FontAwesomeIcons.server, label: 'REST APIs'),
      _SkillItem(icon: FontAwesomeIcons.windowMaximize, label: 'Flutter Web'),
      _SkillItem(icon: FontAwesomeIcons.bug, label: 'Debugging'),
      _SkillItem(icon: FontAwesomeIcons.rulerCombined, label: 'Clean Code'),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: skills.asMap().entries.map((entry) {
        return _SkillChip(
          skill: entry.value,
          index: entry.key,
        );
      }).toList(),
    );
  }
}

class _SkillItem {
  final IconData icon;
  final String label;
  const _SkillItem({required this.icon, required this.label});
}

class _SkillChip extends StatelessWidget {
  final _SkillItem skill;
  final int index;

  const _SkillChip({required this.skill, required this.index});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withOpacity(0.06),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            skill.icon,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Text(
            skill.label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    )
        .animate(delay: (50 * index).ms)
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.15, end: 0);
  }
}
