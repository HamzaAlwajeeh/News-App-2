import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_cubit.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_state.dart';
import 'package:news_app/views/widgets/error_message.dart';
import 'package:news_app/views/widgets/loading_sign.dart';
import 'package:news_app/views/widgets/news_list_view.dart';

class NewsListViewBuilder extends StatelessWidget {
  const NewsListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetNewsCubit, GetNewsState>(
      builder: (context, state) {
        if (state is GetNewsSuccess) {
          return NewsListView(articles: state.articalsList);
        } else if (state is GetNewsFailure) {
          return ErrorMessage(message: state.errorMessage);
        } else {
          return const LoadingSign();
        }
      },
    );
  }
}
