import 'package:hive/hive.dart';
import '../../../../core/error/exceptions.dart';
import 'models/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<void> addToCart(CartItemModel item);
  Future<void> removeFromCart(int productId);
  Future<void> updateQuantity(int productId, int quantity);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final Box<CartItemModel> cartBox;

  CartLocalDataSourceImpl({required this.cartBox});

  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      return cartBox.values.toList();
    } catch (e) {
      throw CacheException("Failed to load cart items");
    }
  }

  @override
  Future<void> addToCart(CartItemModel item) async {
    try {
      // Check if item already exists
      final existingKey = cartBox.keys.firstWhere(
        (key) => cartBox.get(key)?.id == item.id,
        orElse: () => null,
      );

      if (existingKey != null) {
        final existingItem = cartBox.get(existingKey)!;
        final updatedItem = CartItemModel(
          id: existingItem.id,
          title: existingItem.title,
          price: existingItem.price,
          image: existingItem.image,
          quantity: existingItem.quantity + item.quantity,
        );
        await cartBox.put(existingKey, updatedItem);
      } else {
        await cartBox.add(item);
      }
    } catch (e) {
      throw CacheException("Failed to add to cart");
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
     try {
      final keyToDelete = cartBox.keys.firstWhere(
        (key) => cartBox.get(key)?.id == productId,
        orElse: () => null,
      );
      if (keyToDelete != null) {
        await cartBox.delete(keyToDelete);
      }
    } catch (e) {
      throw CacheException("Failed to remove from cart");
    }
  }

  @override
  Future<void> updateQuantity(int productId, int quantity) async {
     try {
       final keyToUpdate = cartBox.keys.firstWhere(
        (key) => cartBox.get(key)?.id == productId,
        orElse: () => null,
      );
      if (keyToUpdate != null) {
         final existingItem = cartBox.get(keyToUpdate)!;
          final updatedItem = CartItemModel(
          id: existingItem.id,
          title: existingItem.title,
          price: existingItem.price,
          image: existingItem.image,
          quantity: quantity,
        );
        await cartBox.put(keyToUpdate, updatedItem);
      }
      
    } catch (e) {
      throw CacheException("Failed to update cart quantity");
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      await cartBox.clear();
    } catch (e) {
       throw CacheException("Failed to clear cart");
    }
  }
}
