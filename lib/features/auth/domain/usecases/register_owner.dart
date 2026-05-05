import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterOwner {
  final AuthRepository repository;

  RegisterOwner(this.repository);

  Future<User> call(String name, String phone, String password) {
    return repository.registerOwner(
      name: name,
      phone: phone,
      password: password,
    );
  }
}