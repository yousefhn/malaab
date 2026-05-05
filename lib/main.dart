import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_malaab/features/auth/presentation/pages/login_page.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'injection.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(); 
  // تهيئة Dependency Injection
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthBloc>(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        // Theme
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),

        // البداية = Splash (Auto Login)
        home: const SplashPage(),

        // Routes
        routes: {
          '/login': (_) =>  LoginPage(), 
          '/home': (_) => const Scaffold(
                body: Center(child: Text('Home Page')),
              ),
        },
      ),
    );
  }
}
