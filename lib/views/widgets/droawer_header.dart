import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/language_cubit/language_cubit.dart';
import 'package:news_app/generated/l10n.dart';

class DrowerHeader extends StatefulWidget {
  const DrowerHeader({super.key});

  @override
  State<DrowerHeader> createState() => _DrowerHeaderState();
}

class _DrowerHeaderState extends State<DrowerHeader> {
  bool isAprabic = false;
  @override
  Widget build(BuildContext context) {
    BlocProvider.of<LanguageCubit>(context).appLanguage == 'ar'
        ? isAprabic = true
        : isAprabic = false;
    setState(() {});
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff79359F), Color(0xffD76EF5)],
          begin: isAprabic ? Alignment.topRight : Alignment.topLeft,
          end: isAprabic ? Alignment.bottomLeft : Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomRight: isAprabic ? Radius.circular(0) : Radius.circular(30),
          bottomLeft: isAprabic ? Radius.circular(30) : Radius.circular(0),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 52,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/News_icon.jpg'),
            ),
          ),
          SizedBox(height: 10),
          Text(
            S.of(context).appTitle,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Text(
            S.of(context).subTitle,
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
