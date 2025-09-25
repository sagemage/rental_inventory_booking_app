import 'package:dartz/dartz.dart';
import '../core/failure.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> signUp({
    required String fullName,
    required String phoneNumber,
    String? email,
    String? address,
    required String password,
    UserRole role = UserRole.client,
  });

  Future<Either<Failure, User>> signIn({
    required String phoneNumberOrEmail,
    required String password,
  });

  Future<Either<Failure, void>> signOut();

  Future<Either<Failure, User>> getCurrentUser();

  Future<Either<Failure, User>> updateProfile(User user);

  Future<Either<Failure, User>> getUserById(String userId);
}
