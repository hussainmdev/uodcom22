import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.trailingText,
    this.isDestructive = false,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final void Function()? onTap;
  final bool isDestructive;
  final String? trailingText;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = isDestructive ? colors.error : colors.onSurface;

    return ListTile(
      onTap: onTap ?? () {},
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          color: color,

          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null) Text(trailingText!),
          trailing ??
              Icon(
                Icons.chevron_left, // Points left in RTL layout
                size: 20,
              ),
        ],
      ),
    );
  }
}
