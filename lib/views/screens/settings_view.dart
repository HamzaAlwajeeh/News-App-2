import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/language_cubit/language_cubit.dart';
import 'package:news_app/cubits/them_cubit/change_theme_cubit.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/views/widgets/custom_button.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).settingsTitle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// اللغة
            Text(
              S.of(context).Language,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: S.of(context).en,
                    onPress: () => _changeLanguage(context, 'en'),
                    color: kPrimaryColor,
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    text: S.of(context).ar,
                    onPress: () => _changeLanguage(context, 'ar'),
                    color: kPrimaryLightColor,
                    textColor: kPrimaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            /// الثيم
            Text(
              S.of(context).theme,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: S.of(context).light,
                    onPress: () => _changeTheme(context, Brightness.light),
                    color: kPrimaryColor,
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    text: S.of(context).dark,
                    onPress: () => _changeTheme(context, Brightness.dark),
                    color: kPrimaryLightColor,
                    textColor: kPrimaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _changeLanguage(BuildContext context, String lang) {
    BlocProvider.of<LanguageCubit>(context).changeLanguage(language: lang);
  }

  void _changeTheme(BuildContext context, Brightness brightness) {
    BlocProvider.of<ChangeThemeCubit>(context).changeTheme(theme: brightness);
  }
}
