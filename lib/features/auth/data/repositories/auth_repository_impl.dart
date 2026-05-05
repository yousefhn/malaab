import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
final AuthLocalDataSource local;
  AuthRepositoryImpl(this.remoteDataSource, this.local);

  @override
  Future<User> registerPlayer({required String name, required String phone, required String password}) {
    return remoteDataSource.registerPlayer(name, phone, password);
  }

  @override
  Future<User> registerOwner({required String name, required String phone, required String password}) {
    return remoteDataSource.registerOwner(name, phone, password);
  }
  
  @override
  Future<void> cacheUser(User user)async {
   await local.cacheUser(user as dynamic);
  }
  
  @override
  Future<User?> getCachedUser() {
     return local.getUser();
  }
  
  @override
  Future<User> login({required String phone, required String password}) async{
       final user = await remoteDataSource.login(phone, password);
    await local.cacheUser(user);
    return user;
  }

  @override
Future<void> logout() async {
  await local.clearUser();
}
}