import 'package:flutter/cupertino.dart';

class ChangeThemeState {}

final class ChangeThemeInitial extends ChangeThemeState {}

final class ChangeThemeChanged extends ChangeThemeState {
  final Brightness themeMode;

  ChangeThemeChanged({required this.themeMode});
}
