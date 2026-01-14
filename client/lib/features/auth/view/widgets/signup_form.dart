import 'package:client/features/auth/view/widgets/auth_button.dart';
import 'package:client/features/auth/view/widgets/custom_field.dart';
import 'package:client/features/auth/view/widgets/social_button.dart';
import 'package:flutter/material.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomField(
                controller: usernameController,
                hintText: 'Username',
                prefixIcon: Icons.person_outline_rounded,
              ),
              SizedBox(height: 30),
              CustomField(
                controller: emailController,
                hintText: 'Email',
                prefixIcon: Icons.email_outlined,
              ),
              SizedBox(height: 30),
              CustomField(
                controller: passwordController,
                hintText: 'Password',
                prefixIcon: Icons.key_sharp,
                obscureText: true,
              ),
          
              SizedBox(height: 40),
          
              AuthButton(text: 'SignUp', onPressed: () {}),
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
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialButton(image: 'assets/images/google_logo.png'),
                  SizedBox(width: 20),
          
                  SocialButton(image: 'assets/images/apple_logo.webp'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
