import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';

class NavBar extends StatelessWidget {
  final Function(int) onItemSelected;
  final int currentIndex;

  const NavBar({
    super.key,
    required this.onItemSelected,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.white10 : Colors.black12,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Logo / Name
          Text(
            'TV',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(width: 8),
          if (!isMobile)
            Text(
              'Twesigye Valentine',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          const Spacer(),

          // Nav items
          if (!isMobile) ...[
            _NavItem(
              label: 'Home',
              isSelected: currentIndex == 0,
              onTap: () => onItemSelected(0),
            ),
            _NavItem(
              label: 'About',
              isSelected: currentIndex == 1,
              onTap: () => onItemSelected(1),
            ),
            _NavItem(
              label: 'Projects',
              isSelected: currentIndex == 2,
              onTap: () => onItemSelected(2),
            ),
            _NavItem(
              label: 'Contact',
              isSelected: currentIndex == 3,
              onTap: () => onItemSelected(3),
            ),
            const SizedBox(width: 16),
          ],

          // Theme toggle
          IconButton(
            onPressed: () => themeProvider.toggleTheme(),
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              size: 22,
            ),
            tooltip: isDark ? 'Light mode' : 'Dark mode',
          ),

          // Mobile menu
          if (isMobile)
            PopupMenuButton<int>(
              icon: const Icon(Icons.menu_rounded),
              onSelected: onItemSelected,
              itemBuilder: (context) => [
                const PopupMenuItem(value: 0, child: Text('Home')),
                const PopupMenuItem(value: 1, child: Text('About')),
                const PopupMenuItem(value: 2, child: Text('Projects')),
                const PopupMenuItem(value: 3, child: Text('Contact')),
              ],
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
