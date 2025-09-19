import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/views/widgets/custom_button.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final String userEmail =
        FirebaseAuth.instance.currentUser?.email ?? 'No Email Provided';
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).profileTitle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            CircleAvatar(
              radius: 45,
              backgroundColor: kPrimaryColor.withOpacity(0.1),
              child: Icon(Icons.person, size: 60, color: kPrimaryColor),
            ),
            const SizedBox(height: 20),
            Text(
              userEmail,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                onPress: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          elevation: 5,
                          title: Text(
                            S.of(context).dialogTitle,
                            style: TextStyle(color: Colors.red),
                          ),
                          content: Text(S.of(context).dialogText),
                          actions: [
                            CustomButton(
                              width: 100,
                              hight: 40,
                              color: kPrimaryLightColor,
                              textColor: kPrimaryColor,
                              text: S.of(context).dialogNo,
                              onPress: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            CustomButton(
                              width: 100,
                              hight: 40,
                              color: Colors.red,
                              textColor: Colors.white,
                              text: S.of(context).dialogYes,
                              onPress: () async {
                                await FirebaseAuth.instance.signOut();
                                Navigator.of(
                                  context,
                                ).popAndPushNamed(kWelcomeView);
                              },
                            ),
                          ],
                        ),
                  );
                },
                color: Colors.redAccent,
                text: S.of(context).logout,
                width: 400,
                hight: 65,
                textColor: Colors.white,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
