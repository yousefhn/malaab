import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterPlayer {
  final AuthRepository repository;

  RegisterPlayer(this.repository);

  Future<User> call(String name, String phone, String password) {
    return repository.registerPlayer(
      name: name,
      phone: phone,
      password: password,
    );
  }
}