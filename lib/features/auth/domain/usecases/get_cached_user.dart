import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class GetCachedUser {
  final AuthRepository repo;
  GetCachedUser(this.repo);

  Future<User?> call() {
    return repo.getCachedUser();
  }
}