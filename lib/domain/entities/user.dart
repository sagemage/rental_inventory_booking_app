import 'package:equatable/equatable.dart';

enum UserRole { client, owner, admin }

class User extends Equatable {
  final String id;
  final String fullName;
  final String phoneNumber;
  final String? email;
  final String? address;
  final UserRole role;
  final String? photoUrl;

  const User({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.email,
    this.address,
    this.role = UserRole.client,
    this.photoUrl,
  });

  @override
  List<Object?> get props =>
      [id, fullName, phoneNumber, email, address, role, photoUrl];
}
