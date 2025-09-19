import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_cubit.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_state.dart';
import 'package:news_app/views/widgets/custom_app_bar.dart';
import 'package:news_app/views/widgets/news_list_view_builder.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});
  static const String route = '/category';
  @override
  Widget build(BuildContext context) {
    String category = ModalRoute.of(context)?.settings.arguments as String;
    BlocProvider.of<GetNewsCubit>(context).getNews(category: category);
    return BlocBuilder<GetNewsCubit, GetNewsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: customAppBar(newsTitle: category),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomScrollView(
              physics: BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 25)),
                NewsListViewBuilder(),
              ],
            ),
          ),
        );
      },
    );
  }
}
