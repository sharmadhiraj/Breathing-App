sealed class SessionEvent {
  const SessionEvent();
}

class SessionStarted extends SessionEvent {
  const SessionStarted();
}

class SessionPaused extends SessionEvent {
  const SessionPaused();
}

class SessionResumed extends SessionEvent {
  const SessionResumed();
}

class SessionTicked extends SessionEvent {
  const SessionTicked();
}
