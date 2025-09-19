import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/them_cubit/change_theme_cubit.dart';

class CustomWidget extends StatefulWidget {
  const CustomWidget({super.key, required this.icon, this.url, this.onTap});

  final IconData icon;
  final String? url;
  final void Function()? onTap;

  @override
  State<CustomWidget> createState() => _CustomWidgetState();
}

class _CustomWidgetState extends State<CustomWidget> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<ChangeThemeCubit>(context).currentTheme == 'dark'
        ? isDark = true
        : isDark = false;
    setState(() {});
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Icon(
            widget.icon,
            size: 28,
            color: isDark ? kPrimaryLightColor : kPrimaryColor,
          ),
        ),
      ),
    );
  }
}
