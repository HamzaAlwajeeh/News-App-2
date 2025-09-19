import 'package:flutter/material.dart';
import 'package:news_app/constants/constants.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({
    super.key,
    required this.title,
    required this.indent,
    required this.endIndent,
    this.text,
    required this.isDark,
  });
  final String title;
  final double indent;
  final double endIndent;
  final String? text;
  final bool isDark;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '$title :',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              text ?? '',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,

                height: 1,
              ),
            ),
          ],
        ),
        Divider(
          thickness: 3,
          color: isDark ? kPrimaryDarkColor : kPrimaryColor,
          indent: indent,
          endIndent: endIndent,
        ),
      ],
    );
  }
}
