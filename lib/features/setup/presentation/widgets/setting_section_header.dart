import 'package:material_ui/material_ui.dart';

class SettingSectionHeader extends StatelessWidget {
  const SettingSectionHeader({
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(title, style: textTheme.titleMedium),
        Text(subtitle, style: textTheme.bodySmall),
      ],
    );
  }
}
