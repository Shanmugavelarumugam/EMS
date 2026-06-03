import '../../../core/error/exceptions.dart';
import 'attendance_status.dart';

/// State machine for managing attendance state transitions
/// Prevents invalid state changes and enforces business rules
class AttendanceStateMachine {
  AttendanceStatus _currentState = AttendanceStatus.notCheckedIn;
  DateTime? _checkInTime;
  DateTime? _breakStartTime;
  DateTime? _checkOutTime;

  /// Get current attendance status
  AttendanceStatus get currentState => _currentState;

  /// Get check-in time
  DateTime? get checkInTime => _checkInTime;

  /// Get break start time
  DateTime? get breakStartTime => _breakStartTime;

  /// Get check-out time
  DateTime? get checkOutTime => _checkOutTime;

  /// Check if can perform check-in
  bool canCheckIn() => _currentState == AttendanceStatus.notCheckedIn;

  /// Check if can start a break
  bool canStartBreak() => _currentState == AttendanceStatus.checkedIn;

  /// Check if can end a break
  bool canEndBreak() => _currentState == AttendanceStatus.onBreak;

  /// Check if can check out
  bool canCheckOut() => _currentState == AttendanceStatus.checkedIn;

  /// Perform check-in
  void checkIn() {
    if (!canCheckIn()) {
      throw InvalidStateTransitionException(
        'Cannot check in from state: ${_currentState.displayName}',
        code: 'INVALID_CHECK_IN',
      );
    }
    _currentState = AttendanceStatus.checkedIn;
    _checkInTime = DateTime.now();
  }

  /// Start a break
  void startBreak({String? reason}) {
    if (!canStartBreak()) {
      throw InvalidStateTransitionException(
        'Cannot start break from state: ${_currentState.displayName}',
        code: 'INVALID_BREAK_START',
      );
    }
    _currentState = AttendanceStatus.onBreak;
    _breakStartTime = DateTime.now();
  }

  /// End a break
  void endBreak() {
    if (!canEndBreak()) {
      throw InvalidStateTransitionException(
        'Cannot end break from state: ${_currentState.displayName}',
        code: 'INVALID_BREAK_END',
      );
    }
    _currentState = AttendanceStatus.checkedIn;
    _breakStartTime = null;
  }

  /// Perform check-out
  void checkOut() {
    if (!canCheckOut()) {
      throw InvalidStateTransitionException(
        'Cannot check out from state: ${_currentState.displayName}. You must end your break first.',
        code: 'INVALID_CHECK_OUT',
      );
    }
    _currentState = AttendanceStatus.checkedOut;
    _checkOutTime = DateTime.now();
  }

  /// Reset state (for new day or testing)
  void reset() {
    _currentState = AttendanceStatus.notCheckedIn;
    _checkInTime = null;
    _breakStartTime = null;
    _checkOutTime = null;
  }

  /// Get state summary
  Map<String, dynamic> toJson() {
    return {
      'currentState': _currentState.displayName,
      'checkInTime': _checkInTime?.toIso8601String(),
      'breakStartTime': _breakStartTime?.toIso8601String(),
      'checkOutTime': _checkOutTime?.toIso8601String(),
    };
  }
}
