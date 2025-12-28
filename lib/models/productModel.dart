class ProductModel {
  final dynamic id;
  final dynamic title;
  final dynamic price;
  final dynamic description;
  final dynamic category;
  final dynamic image;
  final dynamic rating;

  ProductModel({required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });
  factory ProductModel.fromJson(json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: Rating.fromJson(json['rating']),

    );

  }

}
class Rating {
  final dynamic rate;
  final dynamic count;

  Rating({required this.rate, required this.count});
  factory Rating.fromJson( json) {
    return Rating(
      rate: json['rate'],
      count: json['count'],
    );
  }
}


