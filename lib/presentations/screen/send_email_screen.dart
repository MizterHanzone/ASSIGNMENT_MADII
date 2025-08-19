import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/constant/responsive_font.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/core/theme/image.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/button.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/text_box_email.dart';
import 'package:my_grocery/route/app_route.dart';

class SendEmailScreen extends StatefulWidget {
  const SendEmailScreen({super.key});

  @override
  State<SendEmailScreen> createState() => _SendEmailScreenState();
}

class _SendEmailScreenState extends State<SendEmailScreen> {
  bool isLoading = false;
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Future<void> resetPassword() async {
    setState(() => isLoading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      if (kDebugMode) {
        print("Password reset email sent to: ${emailController.text}");
      }
      Get.snackbar("✅ Success", "Check your email to reset your password!");
    } catch (e) {
      Get.snackbar("❌ Error", "$e");
      if (kDebugMode) {
        print("Reset password error: $e");
      }
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        backgroundColor: GColor.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Image.asset(
            arrowLeft,
            width: 24,
            height: 24,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.login);
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Image.asset(
                lock,
                width: 28,
                height: 28,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 100),
            Text(
              "Send Email",
              style: ResponsiveTextStyles.authTitle(context),
            ),
            Text(
              "We’ll send a reset link to your email",
              style: ResponsiveTextStyles.authDescription(context),
            ),
            const SizedBox(height: 30),
            TextBoxEmail(controller: emailController),
            const SizedBox(height: 30),
            CustomButton(
              text: isLoading ? "Sending..." : "Send",
              onPressed: isLoading ? null : resetPassword,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 200,
        child: Image.asset(
          flavour,
          fit: BoxFit.cover,
          width: MediaQuery.of(context).size.width,
        ),
      ),
    );
  }
}
