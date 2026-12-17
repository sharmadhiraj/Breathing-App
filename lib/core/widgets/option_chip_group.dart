import 'dart:ui';

import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class OptionChipGroup<T> extends StatelessWidget {
  const OptionChipGroup({
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
    this.chipHeight = 40,
    this.horizontalPadding = 20,
    super.key,
  });

  final List<T> options;
  final T selected;
  final String Function(T option) labelOf;
  final ValueChanged<T> onSelected;
  final double chipHeight;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        dragDevices: {...PointerDeviceKind.values}
          ..remove(PointerDeviceKind.trackpad),
        scrollbars: false,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 10,
          children: [
            for (final T option in options)
              _OptionChip(
                label: labelOf(option),
                isSelected: option == selected,
                height: chipHeight,
                horizontalPadding: horizontalPadding,
                onTap: () => onSelected(option),
              ),
          ],
        ),
      ),
    );
  }
}

class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.label,
    required this.isSelected,
    required this.height,
    required this.horizontalPadding,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final double height;
  final double horizontalPadding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    final TextStyle style = Theme.of(context).textTheme.bodyMedium!.copyWith(
      color: isSelected ? colors.accent : colors.textSecondary,
      fontVariations: [FontVariation.weight(isSelected ? 700 : 500)],
    );
    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: isSelected ? colors.chipSelected : colors.chip,
        shape: StadiumBorder(
          side: BorderSide(
            color: isSelected ? colors.accent : Colors.transparent,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: height,
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            alignment: Alignment.center,
            child: Text(label, style: style, maxLines: 1),
          ),
        ),
      ),
    );
  }
}
