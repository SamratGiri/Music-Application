import 'package:client/features/auth/view/widgets/custom_field.dart';
import 'package:flutter/material.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomField(
            hintText: 'Username',
            prefixIcon: Icons.person_outline_rounded,
            obscureText: false,
          ),
          SizedBox(height: 30),
          CustomField(
            hintText: 'Email',
            prefixIcon: Icons.email_outlined,
            obscureText: false,
          ),
          SizedBox(height: 30),
          CustomField(
            hintText: 'Password',
            prefixIcon: Icons.key_sharp,
            obscureText: true,
          ),
          Align(
            alignment: AlignmentGeometry.topRight,
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Forget Password ?',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
