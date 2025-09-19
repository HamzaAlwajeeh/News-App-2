import 'package:flutter/material.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/views/widgets/category_card.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CategoryModel> categories = [
      CategoryModel(
        image: 'assets/images/technology.avif',
        categoryName: kTechnologyNews,
        categoryViewName: S.of(context).technologyCategory,
      ),
      CategoryModel(
        image: 'assets/images/sports.avif',
        categoryName: kSportsNews,
        categoryViewName: S.of(context).sportsCategory,
      ),
      CategoryModel(
        image: 'assets/images/entertaiment.avif',
        categoryName: kEntertaimentNews,
        categoryViewName: S.of(context).entertaimentCategory,
      ),
      CategoryModel(
        image: 'assets/images/Be.jpg',
        categoryName: kBusinessNews,
        categoryViewName: S.of(context).busniessCategory,
      ),
      CategoryModel(
        image: 'assets/images/science.avif',
        categoryName: kScienceNews,
        categoryViewName: S.of(context).scienceCategory,
      ),
      CategoryModel(
        image: 'assets/images/health.avif',
        categoryName: kHealthNews,
        categoryViewName: S.of(context).helthCategory,
      ),
      CategoryModel(
        image: 'assets/images/general.avif',
        categoryName: kGeneralNews,
        categoryViewName: S.of(context).generalCategory,
      ),
    ];
    return SizedBox(
      height: 85,
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
        itemCount: categories.length,
      ),
    );
  }
}
