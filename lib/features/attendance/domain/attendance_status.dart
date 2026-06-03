/// Attendance status representing the current state of an employee's attendance
enum AttendanceStatus {
  /// Not checked in yet
  notCheckedIn,

  /// Currently checked in and working
  checkedIn,

  /// On a break
  onBreak,

  /// Checked out for the day
  checkedOut,
}

extension AttendanceStatusExtension on AttendanceStatus {
  String get displayName {
    switch (this) {
      case AttendanceStatus.notCheckedIn:
        return 'Not Checked In';
      case AttendanceStatus.checkedIn:
        return 'Checked In';
      case AttendanceStatus.onBreak:
        return 'On Break';
      case AttendanceStatus.checkedOut:
        return 'Checked Out';
    }
  }

  bool get isActive =>
      this == AttendanceStatus.checkedIn || this == AttendanceStatus.onBreak;
}
