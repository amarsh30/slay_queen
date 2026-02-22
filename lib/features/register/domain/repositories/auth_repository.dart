import 'package:dartz/dartz.dart';
import 'package:slay_queen/features/register/domain/entities/user_entity.dart';
import 'package:slay_queen/core/error/failure/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
  });
}