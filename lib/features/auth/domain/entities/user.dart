import 'package:equatable/equatable.dart';

/// Entity يمثل المستخدم داخل التطبيق
class User extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String role; // player | owner
  final bool isApproved;
  final String? token;

  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.isApproved,
    required this.token,
  });

  @override
  List<Object?> get props => [id, name, phone, role, isApproved, token];
}
