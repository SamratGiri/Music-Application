// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String image;
  const SocialButton({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: IconButton(
        onPressed: () {},
        icon: Image.asset(image),
        padding: EdgeInsets.all(8),
      ),
    );
  }
}
