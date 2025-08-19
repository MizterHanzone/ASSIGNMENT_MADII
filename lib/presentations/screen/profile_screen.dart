import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/constant/responsive_font.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/data/service/auth_google_service.dart';
import 'package:my_grocery/presentations/widget/profile_widgets/setting_item.dart';
import 'package:my_grocery/route/app_route.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<Map<String, dynamic>> _getUserData(String uid) async {
    final doc =
    await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return doc.data() ?? {};
  }

  void _requireLoginDialog() {
    if (Get.isDialogOpen ?? false) return; // prevent multiple dialogs
    Get.defaultDialog(
      title: "Not Logged In",
      middleText: "You need to login to access this feature.",
      textCancel: "Cancel",
      textConfirm: "Login",
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        Get.toNamed(AppRoutes.login);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        /// ✅ Handle loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;

        /// ✅ Show dialog ONLY if no user
        if (user == null) {
          Future.microtask(() => _requireLoginDialog());
        }

        return Scaffold(
          backgroundColor: GColor.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text(
              "My profile",
              style: ResponsiveTextStyles.labelItemProfileTitle(context),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                // Profile header
                Container(
                  width: width,
                  height: 80,
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: GColor.whiteGray,
                  ),
                  child: Center(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(width: 10),
                        Container(
                          width: width * 0.2,
                          height: width * 0.2,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: GColor.white,
                              width: 4,
                            ),
                          ),
                          child: ClipOval(
                            child: user != null
                                ? FutureBuilder<Map<String, dynamic>>(
                              future: _getUserData(user.uid),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                      child: CircularProgressIndicator());
                                }
                                final data = snapshot.data ?? {};
                                final photoUrl = data['photoURL'] ?? "";
                                return photoUrl.isNotEmpty
                                    ? CachedNetworkImage(
                                  imageUrl: photoUrl,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                  const CircularProgressIndicator(),
                                  errorWidget:
                                      (context, url, error) =>
                                  const Icon(Icons.error),
                                )
                                    : Image.asset(
                                  "assets/icon/user.png",
                                  fit: BoxFit.cover,
                                );
                              },
                            )
                                : Image.asset(
                              "assets/icon/user.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            user != null ? FutureBuilder<Map<String, dynamic>>(
                              future: _getUserData(user.uid),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Text("Loading...");
                                }
                                final data = snapshot.data ?? {};
                                return Text(
                                  data['name'] ??
                                      user.displayName ??
                                      "Guest User",
                                  style:
                                  ResponsiveTextStyles.labelUserName(
                                      context),
                                );
                              },
                            )
                                : Text(
                              "Guest User",
                              style: ResponsiveTextStyles.labelUserName(
                                  context),
                            ),
                            Text(
                              user != null
                                  ? (user.email ?? "No email")
                                  : "No email",
                              style:
                              ResponsiveTextStyles.labelEmail(context),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Settings items
                Expanded(
                  child: ListView(
                    children: [
                      SettingItem(
                        iconImage: key,
                        title: "Change password",
                        trailingImage: arrowRightOne,
                        backgroundColor: GColor.yellow,
                        onTap: () {},
                      ),
                      SettingItem(
                        iconImage: notification,
                        title: "Notification",
                        trailingImage: arrowRightOne,
                        backgroundColor: GColor.darkBlue,
                        onTap: () {},
                      ),
                      SettingItem(
                        iconImage: list,
                        title: "Order History",
                        trailingImage: arrowRightOne,
                        backgroundColor: GColor.darkBlue,
                        onTap: () {
                          if (user != null) {
                            Get.toNamed(AppRoutes.orderHistory);
                          } else {
                            _requireLoginDialog();
                          }
                        },
                      ),
                      SettingItem(
                        iconImage: term,
                        title: "Term and Condition",
                        trailingImage: arrowRightOne,
                        backgroundColor: GColor.whiteBlue,
                        onTap: () {},
                      ),
                      SettingItem(
                        iconImage: address,
                        title: "Address",
                        trailingImage: arrowRightOne,
                        backgroundColor: GColor.purple,
                        onTap: () {
                          if (user != null) {
                            // go to address screen
                          } else {
                            _requireLoginDialog();
                          }
                        },
                      ),
                      SettingItem(
                        iconImage: logout,
                        title: "Logout",
                        trailingImage: arrowRightOne,
                        backgroundColor: GColor.red,
                        onTap: user != null
                            ? () {
                          Get.defaultDialog(
                            title: "Logout",
                            middleText:
                            "Are you sure you want to log out?",
                            textCancel: "Cancel",
                            textConfirm: "Logout",
                            confirmTextColor: Colors.white,
                            onConfirm: () async {
                              await FirebaseServices().signOut();
                              Get.back();
                              Get.offAllNamed(AppRoutes.navigate);
                            },
                          );
                        }
                            : _requireLoginDialog,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
