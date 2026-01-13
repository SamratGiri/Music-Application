import 'package:client/features/auth/view/widgets/auth_button.dart';
import 'package:client/features/auth/view/widgets/custom_field.dart';
import 'package:client/features/auth/view/widgets/social_button.dart';
import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();

    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            SizedBox(height: 30),
            CustomField(
              controller: emailController,
              hintText: 'Email',
              prefixIcon: Icons.email_outlined,
              obscureText: false,
            ),
            SizedBox(height: 40),
            CustomField(
              controller: passwordController,
              hintText: 'Password',
              prefixIcon: Icons.key_sharp,
              obscureText: true,
            ),
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'Forget Password ?',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            AuthButton(text: 'Login', onPressed: () {}),
            SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey, height: 1)),
                SizedBox(width: 10),
                Text(' Or Continue With'),
                SizedBox(width: 10),

                Expanded(child: Divider(color: Colors.grey, height: 1)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SocialButton(image: 'assets/images/google_logo.png'),
                SocialButton(image: 'assets/images/apple_logo.webp'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
