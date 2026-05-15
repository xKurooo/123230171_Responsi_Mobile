import 'package:hive/hive.dart';

part 'cart_item_model.g.dart';

@HiveType(typeId: 0)
class CartItem extends HiveObject {
  @HiveField(0)
  final int productId;

  @HiveField(1)
  final String productTitle;

  @HiveField(2)
  final double productPrice;

  @HiveField(3)
  final String productThumbnail;

  @HiveField(4)
  final int quantity;

  @HiveField(5)
  final String username;

  @HiveField(6)
  final String productCategory;

  CartItem({
    required this.productId,
    required this.productTitle,
    required this.productPrice,
    required this.productThumbnail,
    required this.quantity,
    required this.username,
    required this.productCategory,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      productId: productId,
      productTitle: productTitle,
      productPrice: productPrice,
      productThumbnail: productThumbnail,
      quantity: quantity ?? this.quantity,
      username: username,
      productCategory: productCategory,
    );
  }
}
