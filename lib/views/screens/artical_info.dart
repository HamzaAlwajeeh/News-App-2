import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/them_cubit/change_theme_cubit.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/views/widgets/article_info_image.dart';
import 'package:news_app/views/widgets/custom_button.dart';
import 'package:news_app/views/widgets/title_info_widget.dart';

class ArticalInfo extends StatefulWidget {
  const ArticalInfo({super.key});

  @override
  State<ArticalInfo> createState() => _ArticalInfoState();
}

class _ArticalInfoState extends State<ArticalInfo> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    BlocProvider.of<ChangeThemeCubit>(context).currentTheme == 'dark'
        ? isDark = true
        : isDark = false;
    setState(() {});
    final ArticleModel artical =
        ModalRoute.of(context)!.settings.arguments as ArticleModel;

    return Scaffold(
      // appBar: AppBar(title: Text(S.of(context).articleDetails)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ArticleInfoImage(artical: artical),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        Text(
                          artical.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                        TitleWidget(
                          isDark: isDark,
                          title: S.of(context).descriptionTitle,
                          indent: 0,
                          endIndent: 285,
                        ),
                        Text(
                          artical.subTitle ?? '',
                          style: TextStyle(fontSize: 18, height: 1.5),
                        ),
                        const SizedBox(height: 24),

                        TitleWidget(
                          isDark: isDark,
                          title: S.of(context).contentTitle,
                          indent: 0,
                          endIndent: 315,
                        ),
                        Text(
                          artical.content ?? 'No content available',
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.5,

                            // fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 24),

                        TitleWidget(
                          isDark: isDark,
                          title: S.of(context).sourceTitle,
                          indent: 0,
                          endIndent: 265,
                          text: artical.sours?.name ?? 'Unknown Author',
                        ),
                        const SizedBox(height: 24),

                        TitleWidget(
                          isDark: isDark,
                          title: S.of(context).publishedAtTitle,
                          indent: 0,
                          endIndent: 275,
                          text: artical.publishedAt!.substring(0, 10),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(
                top: 16,
                bottom: 30,
                right: 16,
                left: 16,
              ),
              child: CustomButton(
                onPress: () {
                  Navigator.of(context).pushNamed(
                    kArticleWeb,
                    arguments: {
                      'name': artical.sours?.name ?? 'Unknown Author',
                      'url': artical.url ?? '',
                    },
                  );
                },
                color: isDark ? kPrimaryDarkColor : kPrimaryColor,
                text: S.of(context).source,
                textColor: isDark ? kPrimaryColor : kPrimaryDarkColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
