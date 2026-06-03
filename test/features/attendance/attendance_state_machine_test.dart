import 'package:flutter_test/flutter_test.dart';
import 'package:employee_app/features/attendance/domain/attendance_state_machine.dart';
import 'package:employee_app/features/attendance/domain/attendance_status.dart';
import 'package:employee_app/core/error/exceptions.dart';

void main() {
  group('AttendanceStateMachine', () {
    late AttendanceStateMachine stateMachine;

    setUp(() {
      stateMachine = AttendanceStateMachine();
    });

    test('initial state should be notCheckedIn', () {
      expect(stateMachine.currentState, AttendanceStatus.notCheckedIn);
      expect(stateMachine.checkInTime, isNull);
    });

    group('Check-in', () {
      test('should allow check-in from notCheckedIn state', () {
        expect(stateMachine.canCheckIn(), isTrue);

        stateMachine.checkIn();

        expect(stateMachine.currentState, AttendanceStatus.checkedIn);
        expect(stateMachine.checkInTime, isNotNull);
      });

      test('should not allow check-in from checkedIn state', () {
        stateMachine.checkIn();

        expect(stateMachine.canCheckIn(), isFalse);
        expect(
          () => stateMachine.checkIn(),
          throwsA(isA<InvalidStateTransitionException>()),
        );
      });

      test('should not allow check-in from onBreak state', () {
        stateMachine.checkIn();
        stateMachine.startBreak();

        expect(stateMachine.canCheckIn(), isFalse);
      });
    });

    group('Break management', () {
      test('should allow starting break from checkedIn state', () {
        stateMachine.checkIn();

        expect(stateMachine.canStartBreak(), isTrue);

        stateMachine.startBreak(reason: 'Lunch');

        expect(stateMachine.currentState, AttendanceStatus.onBreak);
        expect(stateMachine.breakStartTime, isNotNull);
      });

      test('should not allow starting break from notCheckedIn state', () {
        expect(stateMachine.canStartBreak(), isFalse);
        expect(
          () => stateMachine.startBreak(),
          throwsA(isA<InvalidStateTransitionException>()),
        );
      });

      test('should allow ending break from onBreak state', () {
        stateMachine.checkIn();
        stateMachine.startBreak();

        expect(stateMachine.canEndBreak(), isTrue);

        stateMachine.endBreak();

        expect(stateMachine.currentState, AttendanceStatus.checkedIn);
        expect(stateMachine.breakStartTime, isNull);
      });

      test('should not allow ending break from checkedIn state', () {
        stateMachine.checkIn();

        expect(stateMachine.canEndBreak(), isFalse);
        expect(
          () => stateMachine.endBreak(),
          throwsA(isA<InvalidStateTransitionException>()),
        );
      });
    });

    group('Check-out', () {
      test('should allow check-out from checkedIn state', () {
        stateMachine.checkIn();

        expect(stateMachine.canCheckOut(), isTrue);

        stateMachine.checkOut();

        expect(stateMachine.currentState, AttendanceStatus.checkedOut);
        expect(stateMachine.checkOutTime, isNotNull);
      });

      test('should not allow check-out from onBreak state', () {
        stateMachine.checkIn();
        stateMachine.startBreak();

        expect(stateMachine.canCheckOut(), isFalse);
        expect(
          () => stateMachine.checkOut(),
          throwsA(isA<InvalidStateTransitionException>()),
        );
      });

      test('should not allow check-out from notCheckedIn state', () {
        expect(stateMachine.canCheckOut(), isFalse);
        expect(
          () => stateMachine.checkOut(),
          throwsA(isA<InvalidStateTransitionException>()),
        );
      });
    });

    group('Reset', () {
      test('should reset all state to initial values', () {
        stateMachine.checkIn();
        stateMachine.startBreak();

        stateMachine.reset();

        expect(stateMachine.currentState, AttendanceStatus.notCheckedIn);
        expect(stateMachine.checkInTime, isNull);
        expect(stateMachine.breakStartTime, isNull);
        expect(stateMachine.checkOutTime, isNull);
      });
    });

    group('State summary', () {
      test('should provide JSON representation of state', () {
        stateMachine.checkIn();

        final json = stateMachine.toJson();

        expect(json['currentState'], 'Checked In');
        expect(json['checkInTime'], isNotNull);
        expect(json['breakStartTime'], isNull);
        expect(json['checkOutTime'], isNull);
      });
    });

    group('Complete workflow', () {
      test('should handle full day workflow correctly', () {
        // Start of day
        expect(stateMachine.currentState, AttendanceStatus.notCheckedIn);

        // Check in
        stateMachine.checkIn();
        expect(stateMachine.currentState, AttendanceStatus.checkedIn);

        // Take break
        stateMachine.startBreak(reason: 'Lunch');
        expect(stateMachine.currentState, AttendanceStatus.onBreak);

        // Resume work
        stateMachine.endBreak();
        expect(stateMachine.currentState, AttendanceStatus.checkedIn);

        // Check out
        stateMachine.checkOut();
        expect(stateMachine.currentState, AttendanceStatus.checkedOut);
      });
    });
  });
}
