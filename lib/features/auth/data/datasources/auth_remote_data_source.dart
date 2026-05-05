import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> registerPlayer(String name, String phone, String password);
  Future<UserModel> registerOwner(String name, String phone, String password);
 Future<UserModel> login(String phone, String password);
}

/// Mock API Implementation
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final fb.FirebaseAuth auth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl(this.auth, this.firestore);

   @override
  Future<UserModel> login(String phone, String password) async {
    final credential = await auth.signInWithEmailAndPassword(
      email: '$phone@test.com',
      password: password,
    );

    final doc = await firestore
        .collection('users')
        .doc(credential.user!.uid)
        .get();

    return UserModel.fromJson(doc.data()!);
  }

  @override
  Future<UserModel> registerPlayer(String name, String phone, String password) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: '$phone@test.com',
      password: password,
    );

    final user = UserModel(
      id: credential.user!.uid,
      name: name,
      phone: phone,
      role: 'player',
      isApproved: true,
      token: await credential.user!.getIdToken(),
    );

    await firestore.collection('users').doc(user.id).set(user.toJson());

    return user;
  }

  @override
  Future<UserModel> registerOwner(String name, String phone, String password) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: '$phone@test.com',
      password: password,
    );

    final user = UserModel(
      id: credential.user!.uid,
      name: name,
      phone: phone,
      role: 'owner',
      isApproved: false,
      token:  await credential.user!.getIdToken(),
    );

    await firestore.collection('users').doc(user.id).set(user.toJson());

    return user;
  }
}