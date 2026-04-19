
class SneakersModel {
  int id;
  String name;
  double price;
  String image;
  String description;
  int quantity;
  Rating rating;

  SneakersModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    required this.quantity,
    required this.rating,
  });

  factory SneakersModel.fromJson(Map<String, dynamic> json) => SneakersModel(
    id: json["id"],
    name: json["name"],
    price: json["price"]?.toDouble(),
    image: json["image"],
    description: json["description"],
    quantity: json["quantity"],
    rating: Rating.fromJson(json["rating"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "price": price,
    "image": image,
    "description": description,
    "quantity": quantity,
    "rating": rating.toJson(),
  };
}

class Rating {
  double rate;
  int count;

  Rating({
    required this.rate,
    required this.count,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    rate: json["rate"]?.toDouble(),
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "rate": rate,
    "count": count,
  };
}
