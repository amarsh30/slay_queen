

import 'package:slay_queen/features/register/domain/entities/user_entity.dart';
import 'package:slay_queen/core/error/failure/failure.dart';
import 'package:slay_queen/features/register/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class RegisterUserUseCase {
  final AuthRepository repository;

  RegisterUserUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) {
    return repository.register(email: email, password: password);
  }
}