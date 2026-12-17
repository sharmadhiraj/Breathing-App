import 'package:equatable/equatable.dart';

class PhaseDurations extends Equatable {
  const PhaseDurations({
    required this.breatheIn,
    required this.holdIn,
    required this.breatheOut,
    required this.holdOut,
  });

  const PhaseDurations.uniform(int seconds)
    : breatheIn = seconds,
      holdIn = seconds,
      breatheOut = seconds,
      holdOut = seconds;

  static const int minSeconds = 2;
  static const int maxSeconds = 10;

  final int breatheIn;
  final int holdIn;
  final int breatheOut;
  final int holdOut;

  PhaseDurations copyWith({
    int? breatheIn,
    int? holdIn,
    int? breatheOut,
    int? holdOut,
  }) {
    return PhaseDurations(
      breatheIn: _clamp(breatheIn ?? this.breatheIn),
      holdIn: _clamp(holdIn ?? this.holdIn),
      breatheOut: _clamp(breatheOut ?? this.breatheOut),
      holdOut: _clamp(holdOut ?? this.holdOut),
    );
  }

  static int _clamp(int seconds) => seconds.clamp(minSeconds, maxSeconds);

  @override
  List<Object> get props => [breatheIn, holdIn, breatheOut, holdOut];
}
