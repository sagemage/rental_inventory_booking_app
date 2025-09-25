import 'package:dartz/dartz.dart';
import '../core/failure.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class SignUp {
  final UserRepository repository;
  SignUp(this.repository);

  Future<Either<Failure, User>> call({
    required String fullName,
    required String phoneNumber,
    String? email,
    String? address,
    required String password,
    UserRole role = UserRole.client,
  }) {
    if (fullName.isEmpty || phoneNumber.isEmpty || password.isEmpty) {
      return Future.value(Left(ValidationFailure(message: 'Missing required fields')));
    }
    return repository.signUp(
      fullName: fullName,
      phoneNumber: phoneNumber,
      email: email,
      address: address,
      password: password,
      role: role,
    );
  }
}

class SignIn {
  final UserRepository repository;
  SignIn(this.repository);

  Future<Either<Failure, User>> call({
    required String phoneOrEmail,
    required String password,
  }) {
    if (phoneOrEmail.isEmpty || password.isEmpty) {
      return Future.value(Left(ValidationFailure(message: 'Missing credentials')));
    }
    return repository.signIn(phoneNumberOrEmail: phoneOrEmail, password: password);
  }
}

class GetCurrentUser {
  final UserRepository repository;
  GetCurrentUser(this.repository);

  Future<Either<Failure, User>> call() => repository.getCurrentUser();
}

class UpdateProfile {
  final UserRepository repository;
  UpdateProfile(this.repository);

  Future<Either<Failure, User>> call(User user) => repository.updateProfile(user);
}
