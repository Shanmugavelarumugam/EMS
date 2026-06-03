import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:employee_app/features/attendance/widgets/attendance_confirmation_dialogs.dart';

void main() {
  group('AttendanceConfirmationDialogs', () {
    group('showCheckInConfirmation', () {
      testWidgets('displays location, method, and time', (tester) async {
        // Arrange
        final testTime = DateTime(2024, 1, 1, 9, 0);

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    await AttendanceConfirmationDialogs.showCheckInConfirmation(
                      context,
                      location: 'Test Office, 123 Main St',
                      method: 'GPS',
                      time: testTime,
                    );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();

        // Assert
        expect(find.text('Confirm Check-In'), findsOneWidget);
        expect(find.text('Test Office, 123 Main St'), findsOneWidget);
        expect(find.text('GPS'), findsOneWidget);
      });

      testWidgets('returns true when confirmed', (tester) async {
        // Arrange
        bool? result;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    result =
                        await AttendanceConfirmationDialogs.showCheckInConfirmation(
                          context,
                          location: 'Test Location',
                          method: 'GPS',
                          time: DateTime.now(),
                        );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Confirm'));
        await tester.pumpAndSettle();

        // Assert
        expect(result, true);
      });

      testWidgets('returns false when cancelled', (tester) async {
        // Arrange
        bool? result;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    result =
                        await AttendanceConfirmationDialogs.showCheckInConfirmation(
                          context,
                          location: 'Test Location',
                          method: 'GPS',
                          time: DateTime.now(),
                        );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // Assert
        expect(result, false);
      });
    });

    group('showBreakReasonSelector', () {
      testWidgets('displays all predefined reasons', (tester) async {
        // Arrange
        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    await AttendanceConfirmationDialogs.showBreakReasonSelector(
                      context,
                    );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();

        // Assert
        expect(find.text('Select Break Reason'), findsOneWidget);
        expect(find.text('Tea'), findsOneWidget);
        expect(find.text('Coffee'), findsOneWidget);
        expect(find.text('Lunch'), findsOneWidget);
        expect(find.text('Personal'), findsOneWidget);
        expect(find.text('Other'), findsOneWidget);
      });

      testWidgets('returns selected reason', (tester) async {
        // Arrange
        String? result;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    result =
                        await AttendanceConfirmationDialogs.showBreakReasonSelector(
                          context,
                        );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tea'));
        await tester.pumpAndSettle();

        // Assert
        expect(result, 'Tea');
      });

      testWidgets('returns null when cancelled', (tester) async {
        // Arrange
        String? result = 'initial';

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    result =
                        await AttendanceConfirmationDialogs.showBreakReasonSelector(
                          context,
                        );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // Assert
        expect(result, null);
      });
    });

    group('showCheckOutSummary', () {
      testWidgets('displays work time and check-in/out times', (tester) async {
        // Arrange
        final checkInTime = DateTime(2024, 1, 1, 9, 0);
        final checkOutTime = DateTime(2024, 1, 1, 17, 30);
        final totalWorkTime = const Duration(hours: 8, minutes: 30);

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    await AttendanceConfirmationDialogs.showCheckOutSummary(
                      context,
                      checkInTime: checkInTime,
                      checkOutTime: checkOutTime,
                      totalWorkTime: totalWorkTime,
                      breakCount: 2,
                      totalBreakTime: const Duration(minutes: 30),
                    );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();

        // Assert
        expect(find.text('Check-Out Summary'), findsOneWidget);
        expect(find.textContaining('8h 30m'), findsOneWidget);
      });

      testWidgets('returns true when confirmed', (tester) async {
        // Arrange
        bool? result;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    result =
                        await AttendanceConfirmationDialogs.showCheckOutSummary(
                          context,
                          checkInTime: DateTime.now(),
                          checkOutTime: DateTime.now(),
                          totalWorkTime: const Duration(hours: 8),
                          breakCount: 0,
                          totalBreakTime: Duration.zero,
                        );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Confirm Check-Out'));
        await tester.pumpAndSettle();

        // Assert
        expect(result, true);
      });

      testWidgets('returns false when cancelled', (tester) async {
        // Arrange
        bool? result;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    result =
                        await AttendanceConfirmationDialogs.showCheckOutSummary(
                          context,
                          checkInTime: DateTime.now(),
                          checkOutTime: DateTime.now(),
                          totalWorkTime: const Duration(hours: 8),
                          breakCount: 0,
                          totalBreakTime: Duration.zero,
                        );
                  },
                  child: const Text('Show Dialog'),
                ),
              ),
            ),
          ),
        );

        // Act
        await tester.tap(find.text('Show Dialog'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // Assert
        expect(result, false);
      });
    });
  });
}
