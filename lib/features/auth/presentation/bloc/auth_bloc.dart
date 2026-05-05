import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_cached_user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register_owner.dart';
import '../../domain/usecases/register_player.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterPlayer registerPlayer;
  final RegisterOwner registerOwner;
  final Login login;
  final GetCachedUser getCachedUser;
  final Logout logout;
  final fb.FirebaseAuth firebaseAuth;
  StreamSubscription? _authSubscription;




  AuthBloc(this.registerPlayer, this.registerOwner, this.login, this.getCachedUser,
   this.logout, this.firebaseAuth) : super(AuthInitial()) {
    on<RegisterPlayerEvent>(_onRegisterPlayer);
    on<RegisterOwnerEvent>(_onRegisterOwner);
    on<LoginEvent>(_onLogin);
    on<CheckAuthEvent>(_onCheck);
    on<LogoutEvent>(_onLogout);
      _authSubscription = firebaseAuth.authStateChanges().listen((user) {
      if (user != null) {
        add(UserLoggedInEvent(user.uid));
      } else {
        add(UserLoggedOutEvent());
      }
    });
      on<UserLoggedInEvent>(_onUserLoggedIn);
      on<UserLoggedOutEvent>(_onUserLoggedOut);
  }
  void _onUserLoggedIn(UserLoggedInEvent event, Emitter<AuthState> emit) {
    emit(AuthSuccessFake()); // لاحقاً نجيب بياناته من Firestore
  }

  void _onUserLoggedOut(UserLoggedOutEvent event, Emitter<AuthState> emit) {
    emit(AuthUnauthenticated());
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
  Future<void> _onRegisterPlayer(RegisterPlayerEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await registerPlayer(event.name, event.phone, event.password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onRegisterOwner(RegisterOwnerEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await registerOwner(event.name, event.phone, event.password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

   Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await login(event.phone, event.password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onCheck(CheckAuthEvent event, Emitter<AuthState> emit) async {
  final user = await getCachedUser();
  if (user != null) {
    emit(AuthSuccess(user));
  } else {
    emit(AuthUnauthenticated());
  }
}

Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
  await logout();
  emit(AuthUnauthenticated());
}
}