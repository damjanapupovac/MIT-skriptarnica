import 'package:skriptarnica/models/categories_model.dart';
import 'package:skriptarnica/services/assets_manager.dart';

class AppConstants {
  static const String imageUrl=
  'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg';

  static List<String> bannerImages=[
    "${AssetsManager.imagesPath}/banners/skriptarnica.jpg"
    "${AssetsManager.imagesPath}/banners/skriptarnica2.jpg"
  ];

  static List<CategorieModel> categorieList=[
    CategorieModel(
      id: "${AssetsManager.imagesPath}/categories/book.png",
      name: "Books",
      image: "${AssetsManager.imagesPath}/categories/book.png"
    ),
    CategorieModel(
      id: "${AssetsManager.imagesPath}/categories/stationery.png",
      name: "Stationery",
      image: "${AssetsManager.imagesPath}/categories/stationery.png"
    ),
    CategorieModel(
      id: "${AssetsManager.imagesPath}/categories/t-shirt.png",
      name: "Merch",
      image: "${AssetsManager.imagesPath}/categories/t-shirt.png"
    ),
  ];
}