import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final bool isExpanded;
  final VoidCallback onToggle;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isExpanded ? 200 : 75,
      color: AppColors.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              mouseCursor: SystemMouseCursors.click,
              onTap: () {
                onToggle();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Tooltip(
                    message: isExpanded ? '' : 'Menu',
                    child: Icon(
                      isExpanded ? Icons.menu_open : Icons.menu,
                      color: AppColors.text,
                    ),
                  ),
                  if (isExpanded) const SizedBox(width: 10),
                  if (isExpanded)
                    const Flexible(
                      child: Text(
                        'WDYW?',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // HOME
          SidebarItem(
            isExpanded: isExpanded,
            icon: Icons.home,
            title: isExpanded ? 'Home' : '',
            selected: selectedIndex == 0,
            tooltip: !isExpanded ? 'Home' : '',
            onTap: () => onItemSelected(0),
          ),

          /// LIST
          SidebarItem(
            isExpanded: isExpanded,
            icon: Icons.list_alt,
            title: isExpanded ? 'List' : '',
            selected: selectedIndex == 1,
            tooltip: !isExpanded ? 'List' : '',
            onTap: () => onItemSelected(1),
          ),

          // GOALS
          SidebarItem(
            isExpanded: isExpanded,
            icon: Icons.flag,
            title: isExpanded ? 'Goals' : '',
            selected: selectedIndex == 3,
            tooltip: !isExpanded ? 'Goals' : '',
            onTap: () => onItemSelected(3),
          ),

          // STATISTICS
          SidebarItem(
            isExpanded: isExpanded,
            icon: Icons.bar_chart,
            title: isExpanded ? 'Statistics' : '',
            selected: selectedIndex == 2,
            tooltip: !isExpanded ? 'Statistics' : '',
            onTap: () => onItemSelected(2),
          ),
          const Spacer(),

          // SETTINGS
          SidebarItem(
            isExpanded: isExpanded,
            icon: Icons.settings,
            title: isExpanded ? 'Settings' : '',
            selected: selectedIndex == 4,
            tooltip: !isExpanded ? 'Settings' : '',
            onTap: () => onItemSelected(4),
          ),
        ],
      ),
    );
  }
}

// Sidebar Item Widget ------------------------------------------------------------------
class SidebarItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String tooltip;
  final bool selected;
  final bool isExpanded;
  final VoidCallback onTap;

  const SidebarItem({
    super.key,
    required this.icon,
    required this.title,
    required this.selected,
    required this.isExpanded,
    this.tooltip = '',
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showLabel = isExpanded && constraints.maxWidth >= 85;

        return InkWell(
          mouseCursor: SystemMouseCursors.click,
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 2),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Tooltip(
                  message: tooltip,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: selected
                          ? Border.all(color: AppColors.primary)
                          : null,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      icon,
                      size: 20,
                      color: selected
                          ? AppColors.secondary
                          : const Color(0xB3E8ECF8),
                    ),
                  ),
                ),

                if (showLabel) const SizedBox(width: 10),

                if (showLabel)
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 14,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
