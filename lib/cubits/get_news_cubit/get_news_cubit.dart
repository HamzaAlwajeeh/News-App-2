import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/get_news_cubit/get_news_state.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';

class GetNewsCubit extends Cubit<GetNewsState> {
  GetNewsCubit() : super(GetNewsInitial());

  List<ArticleModel>? articalesList = [];
  getNews({required String category}) async {
    emit(GetNewsLoading());
    try {
      articalesList = await NewsService().getNews(category: category);
      emit(GetNewsSuccess(articalsList: articalesList!));
    } catch (e) {
      emit(GetNewsFailure(errorMessage: e.toString()));
    }
  }
}
