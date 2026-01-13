import 'package:client/features/auth/models/auth_mode.dart';
import 'package:client/features/auth/view/widgets/auth_toggle.dart';
import 'package:client/features/auth/view/widgets/login_form.dart';
import 'package:client/features/auth/view/widgets/signup_form.dart';
import 'package:client/features/auth/viewmodel/auth_viewmodel.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(authModeProvider);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            margin: EdgeInsets.only(top: 10),
            alignment: Alignment.center,

            child: Column(
              children: [
                Image.asset('assets/images/music_logo.jpg', height: 120),
                Text(
                  'An all excess experience',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w300,
                    fontSize: 25,
                  ),
                ),
                SizedBox(height: 30),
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
      ),
    );
  }
}
