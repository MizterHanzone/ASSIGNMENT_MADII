import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/constant/responsive_font.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/image.dart';
import 'package:my_grocery/data/service/auth_facebook_service.dart';
import 'package:my_grocery/data/service/auth_google_service.dart';
import 'package:my_grocery/data/service/authentication_service.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/button.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/social_button.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/text_box_email.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/text_box_number.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/text_box_normal.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/text_box_password.dart';
import 'package:my_grocery/route/app_route.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    nameController.dispose();
    super.dispose();
  }

  void signUp() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    setState(() => isLoading = true);

    String response = await Authenticate().register(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      name: nameController.text.trim(),
      phoneNumber: phoneController.text.trim(),
    );

    setState(() => isLoading = false);

    if (response == "success") {
      Get.offAllNamed(AppRoutes.navigate);
      Get.snackbar("Success", "Account created successfully!");
    } else {
      Get.snackbar("Error", response);
      print("========: $response");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColor.white,
      body: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Image.asset(
                flavour,
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width,
                height: 180,
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                Text(
                  "Register now!",
                  style: ResponsiveTextStyles.authTitle(context),
                ),
                Text(
                  "Create your account for new experience!",
                  style: ResponsiveTextStyles.authDescription(context),
                ),
                const SizedBox(height: 20),
                TextBoxNormal(controller: nameController, label: 'Full name'),
                const SizedBox(height: 20),
                TextBoxEmail(controller: emailController),
                const SizedBox(height: 20),
                TextBoxNumber(controller: phoneController, label: "Phone number", isNumber: true),
                const SizedBox(height: 20),
                TextBoxPassword(controller: passwordController),
                const SizedBox(height: 30),
                CustomButton(
                  text: "Register",
                  onPressed: isLoading ? null : signUp,
                ),
                SizedBox(height: 20,),
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.39,
                      child: SocialButton(
                        text: "Google",
                        onPressed: () async {
                          await FirebaseServices().signInWithGoogle();
                          Get.offAllNamed(AppRoutes.navigate);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.39,
                      child: SocialButton(
                        text: "Facebook",
                        onPressed: () async {
                          setState(() => isLoading = true);
                          try {
                            final userCredential = await signInWithFacebook();
                            if (userCredential != null) {
                              Get.offAllNamed(AppRoutes.navigate);
                              Get.snackbar("Success", "Logged in successfully with Facebook!");
                            } else {
                              Get.snackbar("Error", "Facebook login cancelled or failed.");
                            }
                          } catch (e) {
                            Get.snackbar("Error", "Facebook login failed: $e");
                            if (kDebugMode) {
                              print("Facebook login failed: $e");
                            }
                          } finally {
                            setState(() => isLoading = false);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have account? ",
                      style: ResponsiveTextStyles.authNormalText(context),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.login);
                      },
                      child: Text(
                        "Login!",
                        style: ResponsiveTextStyles.authNormalText(context).copyWith(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 200),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
