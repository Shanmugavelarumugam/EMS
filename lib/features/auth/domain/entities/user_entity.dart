import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role;
  final String designation;
  final String department;
  final String token;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.designation,
    required this.department,
    required this.token,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    role,
    designation,
    department,
    token,
  ];
}
