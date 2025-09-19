import 'package:news_app/helper/api.dart';
import 'package:news_app/models/article_model.dart';

class NewsService {
  Future<List<ArticleModel>?> getNews({required String category}) async {
    Map<String, dynamic> jsonData = await Api().get(
      url:
          "https://newsapi.org/v2/top-headlines?apiKey=b847f4770eb34ebe92027c77bc8d0da5&category=$category",
      token: '',
    );

    List<dynamic> articles = jsonData['articles'];

    List<ArticleModel> articlesList = [];

    for (var article in articles) {
      ArticleModel articleModel = ArticleModel.fromJson(article);
      articlesList.add(articleModel);
    }
    return articlesList;
  }
}
