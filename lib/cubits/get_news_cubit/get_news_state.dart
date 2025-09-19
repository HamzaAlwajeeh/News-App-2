import 'package:news_app/models/article_model.dart';

abstract class GetNewsState {}

class GetNewsInitial extends GetNewsState {}

class GetNewsLoading extends GetNewsState {}

class GetNewsSuccess extends GetNewsState {
  final List<ArticleModel> articalsList;

  GetNewsSuccess({required this.articalsList});
}

class GetNewsFailure extends GetNewsState {
  final String errorMessage;

  GetNewsFailure({required this.errorMessage});
}
