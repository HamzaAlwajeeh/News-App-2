import 'package:flutter/material.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/views/widgets/back_ground.dart';
import 'package:news_app/views/widgets/custom_button.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).welcomeMessage,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              height: 2,
            ),
          ),
          Text(
            S.of(context).subTitle,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              height: 2,
            ),
          ),
          const SizedBox(height: defaultPadding * 2 - 10),
          Row(
            children: [
              const Spacer(),
              Expanded(flex: 8, child: Image.asset('assets/images/welcom.png')),
              const Spacer(),
            ],
          ),

          const SizedBox(height: defaultPadding),
          CustomButton(
            width: 300,
            color: kPrimaryColor,
            text: S.of(context).loginButton,
            onPress: () {
              Navigator.pushNamed(context, kLoginView);
            },
            textColor: kPrimaryLightColor,
          ),

          SizedBox(height: 16),
          CustomButton(
            width: 300,
            color: kPrimaryLightColor,
            text: S.of(context).signupButton,
            onPress: () {
              Navigator.pushNamed(context, kSignUpView);
            },
            textColor: kPrimaryColor,
          ),
        ],
      ),
    );
  }
}
