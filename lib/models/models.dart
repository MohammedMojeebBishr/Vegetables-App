class ProductModel {
  final String id;
  final String name;
  final String image;
  final double price;
  final double? oldPrice;
  final String? discountText;
  final double rating;
  final int reviewsCount;
  final String category;
  final String description;
  final String unit;
  final int stock;
  bool isFavorite;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.oldPrice,
    this.discountText,
    required this.rating,
    required this.reviewsCount,
    required this.category,
    required this.description,
    required this.unit,
    required this.stock,
    this.isFavorite = false,
  });
}

class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
  });
}

class CartItemModel {
  final ProductModel product;
  int quantity;
  String selectedWeight;

  CartItemModel({
    required this.product,
    this.quantity = 1,
    this.selectedWeight = '1 كيلو',
  });

  double get totalPrice => product.price * quantity;
}

class OrderModel {
  final String id;
  final String date;
  final String status;
  final double totalAmount;
  final List<CartItemModel> items;

  OrderModel({
    required this.id,
    required this.date,
    required this.status,
    required this.totalAmount,
    required this.items,
  });
}
