import 'package:breathing_app/core/widgets/option_chip_group.dart';
import 'package:breathing_app/features/setup/presentation/widgets/setting_section_header.dart';
import 'package:material_ui/material_ui.dart';

class OptionSection extends StatelessWidget {
  const OptionSection({
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
    this.chipHeight = 40,
    super.key,
  });

  final String title;
  final String subtitle;
  final List<int> options;
  final int selected;
  final String Function(int option) labelOf;
  final ValueChanged<int> onSelected;
  final double chipHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        SettingSectionHeader(title: title, subtitle: subtitle),
        OptionChipGroup<int>(
          options: options,
          selected: selected,
          labelOf: labelOf,
          onSelected: onSelected,
          chipHeight: chipHeight,
        ),
      ],
    );
  }
}
