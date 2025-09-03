import 'package:flutter/material.dart';
import 'package:sport_app/models/dropdown_item.dart';

class SelectableListTile extends StatelessWidget {
  final DropdownItem item;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget? leading;

  const SelectableListTile({
    super.key, 
    required this.item,
    required this.isSelected,
    required this.onTap,
    this.leading
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: leading,
      minLeadingWidth: 0,
      title: Text(
        item.label,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
      subtitle: item.subtitle != null
          ? Text(
              item.subtitle!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            )
          : null,
      trailing: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.outline,
            width: isSelected ? 6 : 2,
          ),
        ),
      ),
    );
  }
}
