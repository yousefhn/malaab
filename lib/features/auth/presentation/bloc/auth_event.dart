import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RegisterPlayerEvent extends AuthEvent {
  final String name;
  final String phone;
  final String password;

  RegisterPlayerEvent(this.name, this.phone, this.password);
}

class RegisterOwnerEvent extends AuthEvent {
  final String name;
  final String phone;
  final String password;

  RegisterOwnerEvent(this.name, this.phone, this.password);
}

class LoginEvent extends AuthEvent {
  final String phone;
  final String password;

  LoginEvent(this.phone, this.password);
}
class CheckAuthEvent extends AuthEvent {}
class LogoutEvent extends AuthEvent {}
class UserLoggedInEvent extends AuthEvent {
  final String uid;
  UserLoggedInEvent(this.uid);
}

class UserLoggedOutEvent extends AuthEvent {}