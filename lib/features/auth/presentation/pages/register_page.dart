import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  bool isOwner = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Success')),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(controller: nameController),
                TextField(controller: phoneController),
                TextField(controller: passwordController),

                SwitchListTile(
                  title: const Text('Register as Owner'),
                  value: isOwner,
                  onChanged: (v) => setState(() => isOwner = v),
                ),

                if (state is AuthLoading) const CircularProgressIndicator(),

                ElevatedButton(
                  onPressed: () {
                    if (isOwner) {
                      context.read<AuthBloc>().add(
                        RegisterOwnerEvent(
                          nameController.text,
                          phoneController.text,
                          passwordController.text,
                        ),
                      );
                    } else {
                      context.read<AuthBloc>().add(
                        RegisterPlayerEvent(
                          nameController.text,
                          phoneController.text,
                          passwordController.text,
                        ),
                      );
                    }
                  },
                  child: const Text('Register'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}