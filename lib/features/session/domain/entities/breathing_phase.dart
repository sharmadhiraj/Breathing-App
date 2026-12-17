enum BreathingPhase {
  getReady("Get ready", "Get going on your breathing session"),
  breatheIn("Breathe in", "nice and slow"),
  holdIn("Hold softly", "just be here"),
  breatheOut("Breathe out", "you are doing great!"),
  holdOut("Hold gently", "just be here");

  const BreathingPhase(this.title, this.hint);

  final String title;
  final String hint;

  bool get isHold => this == holdIn || this == holdOut;

  bool get isCountdown => this == breatheOut || this == getReady;
}
