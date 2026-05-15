import 'package:hive/hive.dart';
import '../models/cart_item_model.dart';

class CartService {
  static const String _boxName = 'cartBox';

  /// Open the Hive box
  static Future<Box<CartItem>> _openBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      return await Hive.openBox<CartItem>(_boxName);
    }
    return Hive.box<CartItem>(_boxName);
  }

  /// Add item to cart (or update quantity if already exists)
  static Future<void> addToCart(CartItem item) async {
    final box = await _openBox();

    // Check if product already exists for this user
    final existingIndex = box.values.toList().indexWhere(
      (cartItem) =>
          cartItem.productId == item.productId &&
          cartItem.username == item.username,
    );

    if (existingIndex != -1) {
      // Update existing item
      final key = box.keyAt(existingIndex);
      await box.put(key, item);
    } else {
      // Add new item
      await box.add(item);
    }
  }

  /// Get all cart items for a specific user
  static Future<List<CartItem>> getCartItems(String username) async {
    final box = await _openBox();
    return box.values
        .where((item) => item.username == username)
        .toList();
  }

  /// Remove item from cart by productId and username
  static Future<void> removeFromCart(int productId, String username) async {
    final box = await _openBox();
    final itemIndex = box.values.toList().indexWhere(
      (item) => item.productId == productId && item.username == username,
    );

    if (itemIndex != -1) {
      final key = box.keyAt(itemIndex);
      await box.delete(key);
    }
  }

  /// Get cart item count for a specific user
  static Future<int> getCartCount(String username) async {
    final items = await getCartItems(username);
    return items.length;
  }
}
