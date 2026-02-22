import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:slay_queen/core/network/network_info.dart';
import 'package:slay_queen/features/register/domain/entities/user_entity.dart';
import 'package:slay_queen/core/error/failure/failure.dart';

import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure("Tidak ada koneksi internet"));
    }

    try {
      final userModel = await remoteDataSource
          .register(email: email, password: password, )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw TimeoutException('Registrasi timeout setelah 30 detik');
            },
          );

      return Right(userModel.toEntity());
    } on FirebaseAuthException catch (e) {
      // Handle Firebase Auth specific errors
      String errorMessage = "Registrasi gagal";

      if (e.code == 'email-already-in-use') {
        errorMessage = "Email sudah terdaftar. Silakan login.";
      } else if (e.code == 'weak-password') {
        errorMessage = "Password terlalu lemah. Minimal 6 karakter.";
      } else if (e.code == 'invalid-email') {
        errorMessage = "Format email tidak valid.";
      } else if (e.message != null) {
        errorMessage = e.message!;
      }

      return Left(ServerFailure(errorMessage));
    } on TimeoutException {
      return const Left(
        TimeoutFailure(
          "Koneksi lambat, registrasi timeout. Silakan coba lagi.",
        ),
      );
    } catch (e) {
      return Left(ServerFailure("Register gagal: ${e.toString()}"));
    }
  }
}
