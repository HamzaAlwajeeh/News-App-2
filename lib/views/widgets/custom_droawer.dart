import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/views/screens/settings_view.dart';
import 'package:news_app/views/widgets/custom_widget.dart';
import 'package:news_app/views/widgets/droawer_header.dart';

class CustomDroawer extends StatelessWidget {
  const CustomDroawer({super.key});

  //myListTile => function
  ListTile myListTile({
    required IconData icon,
    required String text,
    required GestureTapCallback onTap,
    Color? backGroundColor,
    // ignore: non_constant_identifier_names
    Color IconColor = const Color(0xff79359F),
    Color? textColor,
  }) {
    return ListTile(
      leading: CustomWidget(icon: icon),
      title: Text(text, style: TextStyle(color: textColor, fontSize: 18)),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrowerHeader(),
          const SizedBox(height: 20),
          myListTile(
            icon: Icons.home,
            text: S.of(context).HomeTitle,
            onTap: () {
              Navigator.pop(context);
            },
            backGroundColor: Colors.grey.shade200,
          ),
          myListTile(
            icon: Icons.settings,
            text: S.of(context).settingsTitle,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsView();
                  },
                ),
              );
            },
            backGroundColor: Colors.grey.shade200,
          ),
          myListTile(
            icon: Icons.info,
            text: S.of(context).profileTitle,
            onTap: () {
              Navigator.of(context).pushNamed(
                kUserProfile,
                arguments:
                    FirebaseAuth.instance.currentUser?.email.toString() ?? '',
              );
            },
            backGroundColor: Colors.grey.shade200,
          ),
          const Divider(thickness: 1),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
            child: myListTile(
              icon: Icons.logout,
              text: S.of(context).exitTitle,
              backGroundColor: Colors.red.shade50,
              textColor: Colors.red,
              IconColor: Colors.red,
              onTap: () {
                exit(0);
              },
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
