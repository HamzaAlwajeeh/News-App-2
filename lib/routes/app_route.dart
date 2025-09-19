import 'package:news_app/constants/constants.dart';
import 'package:news_app/views/screens/artical_info.dart';
import 'package:news_app/views/screens/article_web_view.dart';
import 'package:news_app/views/screens/category_view.dart';
import 'package:news_app/views/screens/home_view.dart';
import 'package:news_app/views/screens/login_view.dart';
import 'package:news_app/views/screens/settings_view.dart';
import 'package:news_app/views/screens/sign_up_view.dart';
import 'package:news_app/views/screens/user_profile.dart';

final routes = {
  kLoginView: (_) => LoginView(),
  kSignUpView: (_) => SignUpView(),
  kHomeView: (_) => HomeView(),
  kCategoryView: (_) => CategoryView(),
  kArticleWeb: (_) => ArticleWebView(),
  kSettingsView: (_) => SettingsView(),
  kUserProfile: (_) => ProfileView(),
  kArticaleInfo: (_) => ArticalInfo(),
};
