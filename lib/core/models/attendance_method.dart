enum AttendanceMethod {
  normal('Normal', 'Quick and simple check-in'),
  location('Location-Based', 'Verifies your location'),
  locationCamera('Location + Camera', 'Maximum verification');

  final String displayName;
  final String description;

  const AttendanceMethod(this.displayName, this.description);
}
