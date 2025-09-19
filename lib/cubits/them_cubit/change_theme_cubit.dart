import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/them_cubit/change_theme_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangeThemeCubit extends Cubit<ChangeThemeState> {
  ChangeThemeCubit() : super(ChangeThemeInitial());
  late String currentTheme = 'light';
  Future<void> changeTheme({required Brightness theme}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      "themeMode",
      theme == Brightness.dark ? "dark" : "light",
    );
    currentTheme = theme == Brightness.dark ? "dark" : "light";
    emit(ChangeThemeChanged(themeMode: theme));
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString("themeMode");

    final brightness =
        savedTheme == "dark" ? Brightness.dark : Brightness.light;
    emit(ChangeThemeChanged(themeMode: brightness));
  }
}
