import 'package:flutter/material.dart';
import 'package:news_app/constants/constants.dart';

PreferredSizeWidget? customAppBar({String newsTitle = kGeneralNews}) {
  return AppBar(
    centerTitle: true,
    elevation: 0,
    title: Text(
      newsTitle,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
    ),
  );
}
