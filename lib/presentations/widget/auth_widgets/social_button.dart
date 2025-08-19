import 'package:flutter/material.dart';
import 'package:my_grocery/core/constant/responsive_font.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const SocialButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.shade200,
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            text,
            style: ResponsiveTextStyles.authNormalText(context),
          ),
        ),
      ),
    );
  }
}
