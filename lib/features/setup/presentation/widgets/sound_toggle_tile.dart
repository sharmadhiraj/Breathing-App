import 'package:breathing_app/features/setup/presentation/widgets/setting_section_header.dart';
import 'package:material_ui/material_ui.dart';

class SoundToggleTile extends StatelessWidget {
  const SoundToggleTile({
    required this.isEnabled,
    required this.onChanged,
    super.key,
  });

  final bool isEnabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: SettingSectionHeader(
            title: "Sound",
            subtitle: "Gentle chime between phases",
          ),
        ),
        Semantics(
          toggled: isEnabled,
          label: "Sound",
          child: SizedBox(
            width: 40,
            height: 24,
            child: FittedBox(
              child: Switch(value: isEnabled, onChanged: onChanged),
            ),
          ),
        ),
      ],
    );
  }
}
