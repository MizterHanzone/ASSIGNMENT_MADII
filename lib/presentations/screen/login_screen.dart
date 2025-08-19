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
import 'package:my_grocery/presentations/widget/auth_widgets/text_box_password.dart';
import 'package:my_grocery/route/app_route.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() async {
    if (emailController.text.isEmpty) {
      Get.snackbar("Error", "Email cannot be empty");
      return;
    }
    if (passwordController.text.isEmpty) {
      Get.snackbar("Error", "Password cannot be empty");
      return;
    }

    setState(() {
      isLoading = true;
    });

    String response = await Authenticate().login(
      email: emailController.text,
      password: passwordController.text,
    );

    setState(() {
      isLoading = false;
    });

    if (response.startsWith("Login successful")) {
      Get.offAllNamed(AppRoutes.navigate);
      Get.snackbar("Success", "Logged in successfully!");
    } else {
      Get.snackbar("Error", response);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColor.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 100),
              Text(
                "Welcome!",
                style: ResponsiveTextStyles.authTitle(context),
              ),
              Text(
                "Login to Mood!",
                style: ResponsiveTextStyles.authDescription(context),
              ),
              const SizedBox(height: 30),
              TextBoxEmail(controller: emailController),
              const SizedBox(height: 20),
              TextBoxPassword(controller: passwordController),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.sendEmail);
                },
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Forgot password?",
                    style: ResponsiveTextStyles.authNormalText(context),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: "Login",
                onPressed: isLoading ? null : login,
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Divider(height: 1, color: GColor.blackGray,)),
                  SizedBox(width: 10,),
                  Text(
                    "Continue with",
                    style: ResponsiveTextStyles.authNormalText(context),
                  ),
                  SizedBox(width: 10,),
                  Expanded(child: Divider(height: 1, color: GColor.blackGray,)),
                ],
              ),
              SizedBox(height: 20,),
              // Row(
              //   children: [
              //     CustomButton(
              //       text: "Continue with Google",
              //       onPressed: () async {
              //         await FirebaseServices().signInWithGoogle();
              //         Get.offAllNamed(AppRoutes.navigate);
              //       },
              //     ),
              //     SizedBox(width: 10,),
              //     CustomButton(
              //       text: "Login with Facebook",
              //       onPressed: () async {
              //         setState(() => isLoading = true);
              //
              //         try {
              //           final userCredential = await signInWithFacebook();
              //
              //           if (userCredential != null) {
              //             // Login successful
              //             Get.offAllNamed(AppRoutes.navigate);
              //             Get.snackbar("Success", "Logged in successfully with Facebook!");
              //           } else {
              //             // Login failed or cancelled
              //             Get.snackbar("Error", "Facebook login cancelled or failed.");
              //           }
              //         } catch (e) {
              //           Get.snackbar("Error", "Facebook login failed: $e");
              //           if (kDebugMode) {
              //             print("Facebook login failed: $e");
              //           }
              //         } finally {
              //           setState(() => isLoading = false);
              //         }
              //       },
              //     ),
              //   ],
              // ),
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
                    "Don't have account? ",
                    style: ResponsiveTextStyles.authNormalText(context),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.register);
                    },
                    child: Text(
                      "Register now!",
                      style: ResponsiveTextStyles.authNormalText(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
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
