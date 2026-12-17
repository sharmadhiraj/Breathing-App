import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class CreditFooter extends StatelessWidget {
  const CreditFooter({super.key});

  static final Uri _repositoryUri = Uri.parse(
    "https://github.com/sharmadhiraj/Breathing-App",
  );

  @override
  Widget build(BuildContext context) {
    final Color color = AppColors.of(context).textSecondary;
    final TextStyle style = AppTextStyles.lato(size: 12, color: color);
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text("Made by Dhiraj Sharma", style: style),
        Text("  \u00b7  ", style: style),
        Semantics(
          button: true,
          label: "Open the source code on GitHub",
          child: TextButton(
            onPressed: () => launchUrl(_repositoryUri),
            child: Text(
              "Source on GitHub",
              style: style.copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ),
      ],
    );
  }
}
