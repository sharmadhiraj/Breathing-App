import 'dart:math';

import 'package:breathing_app/core/constants/app_assets.dart';
import 'package:breathing_app/core/layout/app_breakpoints.dart';
import 'package:breathing_app/core/widgets/sky/sky_decorations_painter.dart';
import 'package:material_ui/material_ui.dart';

class SkyBackground extends StatelessWidget {
  const SkyBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: _Sky(key: ValueKey<bool>(isDark), isDark: isDark),
        ),
        child,
      ],
    );
  }
}

class _Sky extends StatelessWidget {
  const _Sky({required this.isDark, super.key});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final Size size = constraints.biggest;
          final double unit = size.width < AppBreakpoints.wide
              ? size.width
              : max(size.width * 0.28, 420);
          return Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(decoration: BoxDecoration(gradient: _gradient)),
              CustomPaint(painter: SkyDecorationsPainter(isDark: isDark)),
              ..._buildClouds(size, unit),
            ],
          );
        },
      ),
    );
  }

  LinearGradient get _gradient => isDark
      ? const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A1128), Color(0xFF2C1A4D), Color(0xFF3A2260)],
          stops: [0, 0.45, 1],
        )
      : const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFFF2EAF3), Color(0xFFF8F0EF), Color(0xFFFEF5EA)],
          stops: [0.2, 0.6, 1],
        );

  List<Widget> _buildClouds(Size size, double unit) {
    return isDark
        ? _buildDarkClouds(size, unit)
        : _buildLightClouds(size, unit);
  }

  List<Widget> _buildLightClouds(Size size, double unit) {
    return [
      _buildCloud(
        AppAssets.lightCloudLarge,
        unit * 0.95,
        top: -unit * 0.05,
        right: -unit * 0.2,
      ),
      _buildCloud(
        AppAssets.lightCloudMedium,
        unit * 0.7,
        top: size.height * 0.12,
        left: -unit * 0.25,
        alpha: 0.5,
      ),
      _buildCloud(
        AppAssets.lightCloudLarge,
        unit * 1.1,
        bottom: -unit * 0.08,
        left: -unit * 0.3,
      ),
      _buildCloud(
        AppAssets.lightCloudMedium,
        unit * 0.85,
        bottom: -unit * 0.12,
        left: unit * 0.1,
        alpha: 0.9,
      ),
      _buildCloud(
        AppAssets.lightCloudLarge,
        unit * 1.0,
        bottom: unit * 0.02,
        right: -unit * 0.3,
      ),
    ];
  }

  List<Widget> _buildDarkClouds(Size size, double unit) {
    return [
      _buildCloud(
        AppAssets.darkCloudLarge,
        unit * 0.95,
        top: -unit * 0.18,
        right: unit * 0.05,
        tint: false,
      ),
      _buildCloud(
        AppAssets.darkCloudMedium,
        unit * 0.45,
        top: size.height * 0.3,
        right: -unit * 0.1,
        tint: false,
      ),
      _buildCloud(
        AppAssets.darkCloudLarge,
        unit * 1.3,
        bottom: -unit * 0.1,
        left: -unit * 0.2,
        tint: false,
      ),
      _buildCloud(
        AppAssets.darkCloudMedium,
        unit * 0.95,
        bottom: unit * 0.02,
        left: unit * 0.1,
        tint: false,
      ),
    ];
  }

  Widget _buildCloud(
    String asset,
    double width, {
    double? top,
    double? bottom,
    double? left,
    double? right,
    double alpha = 1,
    bool tint = true,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      width: width,
      child: Image.asset(
        asset,
        fit: BoxFit.fitWidth,
        color: tint ? Colors.white.withValues(alpha: alpha) : null,
        colorBlendMode: tint ? BlendMode.srcIn : null,
      ),
    );
  }
}
