/// Outcome of checking a PIN.
///
/// Sealed, so the UI must handle every case: the compiler reports
/// any case that is missed in a `switch`.
sealed class PinResult {
  const PinResult();
}

/// The PIN was correct and a session has started.
final class PinAccepted extends PinResult {
  const PinAccepted();
}

/// The PIN was wrong.
final class PinRejected extends PinResult {
  const PinRejected({required this.attemptsLeft});

  /// Wrong attempts still allowed before PIN entry is blocked.
  final int attemptsLeft;
}

/// Too many wrong attempts: PIN entry is blocked for a while.
final class PinLockedOut extends PinResult {
  const PinLockedOut({required this.until});

  /// When PIN entry becomes available again.
  final DateTime until;
}
