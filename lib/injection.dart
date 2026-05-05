
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/get_cached_user.dart';
import 'features/auth/domain/usecases/login.dart';
import 'features/auth/domain/usecases/logout.dart';
import 'features/auth/domain/usecases/register_owner.dart';
import 'features/auth/domain/usecases/register_player.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

 Future<void> init() async{
    final prefs = await SharedPreferences.getInstance();
      sl.registerLazySingleton(() => prefs);
  // DataSource
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl(),sl(),),);
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl()));
sl.registerLazySingleton(() => FirebaseAuth.instance);
sl.registerLazySingleton(() => FirebaseFirestore.instance);
  // Repository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));

  // UseCases
  sl.registerLazySingleton(() => RegisterPlayer(sl()));
  sl.registerLazySingleton(() => RegisterOwner(sl()));
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => GetCachedUser(sl()));
sl.registerLazySingleton(() => Logout(sl()));
  // Bloc
  sl.registerFactory(() => AuthBloc(sl(), sl(),sl(),sl(),sl(),sl(),));
}