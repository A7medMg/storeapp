import '../models/productModel.dart';

class Favorites {
  static List<ProductModel> items = [];

  static bool isFavorite(ProductModel product) {
    return items.any((p) => p.id == product.id);
  }

  static void toggleFavorite(ProductModel product) {
    if (isFavorite(product)) {
      items.removeWhere((p) => p.id == product.id);
    } else {
      items.add(product);
    }
  }
}