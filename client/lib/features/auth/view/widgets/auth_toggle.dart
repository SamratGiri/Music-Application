import 'package:client/features/auth/models/auth_mode.dart';
import 'package:client/features/auth/view/widgets/toggle_button.dart';
import 'package:client/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthToggle extends ConsumerWidget {
  const AuthToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(authModeProvider);
    final isSignUp = mode == AuthMode.signup;

    return Container(
      height: 52,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        // Modern glassmorphism-style background
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey.shade200.withValues(alpha: 0.9),
            Colors.grey.shade100.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.8),
            blurRadius: 10,
            offset: const Offset(0, -2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              alignment: isSignUp
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                child: Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    // Beautiful gradient for active state
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF667EEA), // Purple-blue
                        Color(0xFF764BA2), // Purple
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF667EEA).withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: const Color(0xFF764BA2).withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: ToggleButton(
                    text: 'Sign Up',
                    isActive: mode == AuthMode.signup,
                    onTap: () {
                      ref.read(authModeProvider.notifier).state =
                          AuthMode.signup;
                    },
                  ),
                ),
                Expanded(
                  child: ToggleButton(
                    text: 'Login',
                    isActive: mode == AuthMode.login,
                    onTap: () {
                      ref.read(authModeProvider.notifier).state =
                          AuthMode.login;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
