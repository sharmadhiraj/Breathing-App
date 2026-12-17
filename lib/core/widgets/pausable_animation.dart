import 'dart:ui';

import 'package:flutter/widgets.dart';

class PausableAnimation extends StatefulWidget {
  const PausableAnimation({
    required this.from,
    required this.to,
    required this.duration,
    required this.isPaused,
    required this.restartKey,
    required this.builder,
    this.curve = Curves.linear,
    super.key,
  });

  final double from;
  final double to;
  final Duration duration;
  final bool isPaused;
  final Object restartKey;
  final Curve curve;
  final Widget Function(BuildContext context, double value) builder;

  @override
  State<PausableAnimation> createState() => _PausableAnimationState();
}

class _PausableAnimationState extends State<PausableAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void initState() {
    super.initState();
    if (!widget.isPaused) _controller.forward();
  }

  @override
  void didUpdateWidget(PausableAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.restartKey != widget.restartKey) {
      _controller
        ..duration = widget.duration
        ..value = 0;
      if (!widget.isPaused) _controller.forward();
    } else if (oldWidget.isPaused != widget.isPaused) {
      widget.isPaused ? _controller.stop() : _resume();
    }
  }

  void _resume() {
    final Duration remaining = widget.duration * (1 - _controller.value);
    _controller.animateTo(1, duration: remaining);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? _) {
        final double progress = widget.curve.transform(_controller.value);
        return widget.builder(
          context,
          lerpDouble(widget.from, widget.to, progress)!,
        );
      },
    );
  }
}
