import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/auth_cubit/auth_cubit.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_cubit.dart';
import 'package:news_app/cubits/language_cubit/language_cubit.dart';
import 'package:news_app/cubits/language_cubit/language_state.dart';
import 'package:news_app/cubits/them_cubit/change_theme_cubit.dart';
import 'package:news_app/cubits/them_cubit/change_theme_state.dart';
import 'package:news_app/firebase_options.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/routes/app_route.dart';
import 'package:news_app/simple_bloc_observer.dart';
import 'package:news_app/views/screens/home_view.dart';
import 'package:news_app/views/screens/welcome_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  final savedLang = sharedPreferences.getString('language') ?? 'en';
  final savedTheme = sharedPreferences.getString('themeMode') ?? 'light';
  final savedUser = FirebaseAuth.instance.currentUser?.email;

  Bloc.observer = SimpleBlocObserver();
  runApp(
    NewsApp(
      savedLang: savedLang,
      currentUser: savedUser,
      savedTheme: savedTheme,
    ),
  );
}

class NewsApp extends StatelessWidget {
  final String savedLang;
  final String? currentUser;
  final String savedTheme;

  const NewsApp({
    super.key,
    required this.savedLang,
    this.currentUser,
    required this.savedTheme,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GetNewsCubit()),
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(
          create:
              (_) =>
                  ChangeThemeCubit()..changeTheme(
                    theme:
                        savedTheme == 'dark'
                            ? Brightness.dark
                            : Brightness.light,
                  ),
        ),
        BlocProvider(
          create: (_) => LanguageCubit()..changeLanguage(language: savedLang),
        ),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, languageState) {
          return BlocBuilder<ChangeThemeCubit, ChangeThemeState>(
            builder: (context, themeState) {
              final selectedLang =
                  languageState is LanguageChanged
                      ? languageState.language
                      : savedLang;

              Brightness selectedTheme =
                  themeState is ChangeThemeChanged
                      ? themeState.themeMode
                      : savedTheme == 'dark'
                      ? Brightness.dark
                      : Brightness.light;

              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'News App',
                locale: Locale(selectedLang),
                supportedLocales: S.delegate.supportedLocales,
                localizationsDelegates: const [
                  S.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                theme: buildAppTheme(selectedTheme),
                routes: routes,
                home:
                    currentUser != null
                        ? const HomeView()
                        : const WelcomeView(),
              );
            },
          );
        },
      ),
    );
  }

  ThemeData buildAppTheme(Brightness theme) {
    final bool isDark = theme == Brightness.dark;

    return ThemeData(
      brightness: isDark ? Brightness.dark : Brightness.light,
      useMaterial3: false,
      primaryColor: isDark ? kPrimaryDarkColor : kPrimaryColor,
      scaffoldBackgroundColor:
          isDark ? kScaffoldDarkColor : kScaffoldLightColor,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? kPrimaryDarkColor : kPrimaryColor,
        iconTheme: IconThemeData(color: isDark ? Colors.black : Colors.white),
        titleTextStyle: TextStyle(
          color: isDark ? Colors.black : Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: isDark ? Colors.black : Colors.white,
          backgroundColor: isDark ? kPrimaryDarkColor : kPrimaryColor,
          shape: const StadiumBorder(),
          maximumSize: const Size(double.infinity, 56),
          minimumSize: const Size(double.infinity, 56),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? kPrimaryDarkBackground : kPrimaryLightColor,
        iconColor: isDark ? kPrimaryDarkColor : kPrimaryColor,
        prefixIconColor: isDark ? kPrimaryDarkColor : kPrimaryColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: defaultPadding,
          vertical: defaultPadding,
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
          borderSide: BorderSide.none,
        ),
      ),
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: isDark ? kTextDarkColor : kTextLightColor),
      ),
    );
  }
}
