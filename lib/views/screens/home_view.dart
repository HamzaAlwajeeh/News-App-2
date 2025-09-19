import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_cubit.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/views/widgets/categories_list_view.dart';
import 'package:news_app/views/widgets/custom_app_bar.dart';
import 'package:news_app/views/widgets/custom_droawer.dart';
import 'package:news_app/views/widgets/news_list_view_builder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String route = '/';

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<GetNewsCubit>(context).getNews(category: kGeneralNews);
    return Scaffold(
      appBar: customAppBar(newsTitle: S.of(context).generalCategory),
      drawer: CustomDroawer(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(child: CategoriesListView()),
            SliverToBoxAdapter(child: SizedBox(height: 25)),
            NewsListViewBuilder(),
          ],
        ),
      ),
    );
  }
}
