import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/section_title.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            title: 'Get In Touch',
            subtitle: 'Let\'s build something great together',
          ),
          const SizedBox(height: 40),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(isMobile ? 28 : 48),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark ? Colors.white10 : Colors.black.withOpacity(0.06),
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Have a project in mind or just want to say hi?',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ).animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 12),
                Text(
                  'I\'m always open to discussing new opportunities, collaborations, or interesting ideas.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.6),
                        height: 1.6,
                      ),
                ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                const SizedBox(height: 36),

                // Contact buttons
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    _ContactButton(
                      icon: FontAwesomeIcons.envelope,
                      label: 'twesigyepastor7@gmail.com',
                      onTap: () =>
                          _launchUrl('mailto:twesigyepastor7@gmail.com'),
                    ),
                    _ContactButton(
                      icon: FontAwesomeIcons.github,
                      label: 'GitHub',
                      onTap: () => _launchUrl(
                        'https://github.com/twesigyepastor6-val/Flutter-applications-',
                      ),
                    ),
                    // Add these when you have the links:
                    // _ContactButton(
                    //   icon: FontAwesomeIcons.linkedin,
                    //   label: 'LinkedIn',
                    //   onTap: () => _launchUrl('https://linkedin.com/in/YOUR_HANDLE'),
                    // ),
                    // _ContactButton(
                    //   icon: FontAwesomeIcons.xTwitter,
                    //   label: 'X',
                    //   onTap: () => _launchUrl('https://x.com/YOUR_HANDLE'),
                    // ),
                  ],
                ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
              ],
            ),
          ),
          const SizedBox(height: 64),

          // Footer
          Center(
            child: Text(
              '© ${DateTime.now().year} Twesigye Valentine. Built with Flutter.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.4),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ContactButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: FaIcon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: BorderSide(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
        ),
      ),
    );
  }
}
