import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> registerPlayer({
    required String name,
    required String phone,
    required String password,
  });

  Future<User> registerOwner({
    required String name,
    required String phone,
    required String password,
  });

  Future<User> login({ 
    required String phone,
    required String password,
  });

  Future<void> cacheUser(User user);

  Future<User?> getCachedUser();
  
  Future<void> logout();
}