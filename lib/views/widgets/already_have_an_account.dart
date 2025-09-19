import 'package:flutter/material.dart';
import 'package:news_app/generated/l10n.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({
    super.key,
    required this.login,
    required this.onTap,
  });

  final bool login;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          login
              ? S.of(context).dontHaveAccountMessage
              : S.of(context).alreadyHaveAccountMessage,
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            login
                ? S.of(context).signUpNavigator
                : S.of(context).signinNavigator,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
