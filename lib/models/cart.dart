import '../models/productModel.dart';

class Carts {
  static List<ProductModel> items = [];

  static bool isInCart(ProductModel product) {
    return items.any((p) => p.id == product.id);
  }

  static void toggleCarts(ProductModel product) {
    if (isInCart(product)) {
      items.removeWhere((p) => p.id == product.id);
    } else {
      items.add(product);
    }
  }
}