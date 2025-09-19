import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/language_cubit/language_cubit.dart';
import 'package:news_app/cubits/them_cubit/change_theme_cubit.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/views/widgets/custom_button.dart';

class GroupLangThemeButtons extends StatelessWidget {
  const GroupLangThemeButtons({
    super.key,
    this.isLanguage = false,
    this.isTheme = false,
  });
  final bool isLanguage;
  final bool isTheme;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 300,
          height: 56,
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Text(
              isLanguage ? S.of(context).Language : S.of(context).theme,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                height: 1,
                color: kPrimaryLightColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: defaultPadding),
        SizedBox(
          width: 300,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomButton(
                width: 145,
                color: kPrimaryColor,
                text: isLanguage ? S.of(context).en : S.of(context).light,
                onPress: () async {
                  isLanguage
                      ? changeLanguage(context, 'en')
                      : changeTheme(context, Brightness.light);
                },
                textColor: kPrimaryLightColor,
              ),
              CustomButton(
                width: 145,
                color: kPrimaryLightColor,
                text: isLanguage ? S.of(context).ar : S.of(context).dark,
                onPress: () async {
                  isLanguage
                      ? changeLanguage(context, 'ar')
                      : changeTheme(context, Brightness.dark);
                },
                textColor: kPrimaryColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void changeLanguage(BuildContext context, String language) {
    BlocProvider.of<LanguageCubit>(context).changeLanguage(language: language);
  }

  void changeTheme(BuildContext context, Brightness theme) {
    BlocProvider.of<ChangeThemeCubit>(context).changeTheme(theme: theme);
  }
}
