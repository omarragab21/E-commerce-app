import 'package:hive/hive.dart';
import '../entities/cart_item_entity.dart';

part 'cart_item_model.g.dart';

@HiveType(typeId: 0)
class CartItemModel extends CartItemEntity {
  @HiveField(0)
  final int id; // Map productId to id for Hive
  @HiveField(1)
  final String title;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final String image;
  @HiveField(4)
  final int quantity;

  const CartItemModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
  }) : super(
          productId: id,
          title: title,
          price: price,
          image: image,
          quantity: quantity,
        );

  factory CartItemModel.fromEntity(CartItemEntity entity) {
    return CartItemModel(
      id: entity.productId,
      title: entity.title,
      price: entity.price,
      image: entity.image,
      quantity: entity.quantity,
    );
  }
}
