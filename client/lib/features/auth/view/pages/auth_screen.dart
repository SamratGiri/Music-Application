import 'package:client/features/auth/models/auth_mode.dart';
import 'package:client/features/auth/view/widgets/auth_toggle.dart';
import 'package:client/features/auth/view/widgets/login_form.dart';
import 'package:client/features/auth/view/widgets/signup_form.dart';
import 'package:client/features/auth/viewmodel/auth_viewmodel.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthScreen extends ConsumerWidget {
  AuthScreen({super.key});

  late final TextEditingController usernameController = TextEditingController();
  late final TextEditingController emailController = TextEditingController();

  late final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(authModeProvider);
    return Scaffold(
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.only(top: 50),
          alignment: Alignment.center,

          child: Column(
            children: [
              Text('data'),
              Text(
                'An all excess experience',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              SizedBox(height: 10),
              AuthToggle(),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 100),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: mode == AuthMode.signup
                    ? const SignupForm()
                    : LoginForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
