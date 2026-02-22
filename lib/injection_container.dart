import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:slay_queen/core/network/network_info.dart';
import 'package:slay_queen/core/storage/auth_storage.dart';
import 'package:slay_queen/features/register/domain/usecases/registrasi_user_usecase.dart';

import 'features/register/data/datasources/auth_remote_datasource.dart';
import 'features/register/data/repositories/auth_repository_impl.dart';
import 'features/register/domain/repositories/auth_repository.dart';
import 'features/register/presentation/bloc/register_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// 🔥 External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  
  // SharedPreferences - harus await karena async
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  /// 🔥 Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(Connectivity()));
  sl.registerLazySingleton(() => AuthStorage(sl()));

  /// 🔥 DataSource
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(firebaseAuth: sl(), firestore: sl()),
  );

  /// 🔥 Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  /// 🔥 UseCase
  sl.registerLazySingleton(() => RegisterUserUseCase(sl()));

  /// 🔥 Bloc
  sl.registerFactory(() => RegisterBloc(sl(), sl()));
}
