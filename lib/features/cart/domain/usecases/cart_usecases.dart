import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cart_item_entity.dart';
import '../repositories/cart_repository.dart';

class GetCartItemsUseCase implements UseCase<List<CartItemEntity>, NoParams> {
  final CartRepository repository;
  GetCartItemsUseCase(this.repository);
  @override
  Future<Either<Failure, List<CartItemEntity>>> call(NoParams params) => repository.getCartItems();
}

class AddToCartUseCase implements UseCase<void, CartItemEntity> {
  final CartRepository repository;
  AddToCartUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(CartItemEntity params) => repository.addToCart(params);
}

class RemoveFromCartUseCase implements UseCase<void, int> {
  final CartRepository repository;
  RemoveFromCartUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(int params) => repository.removeFromCart(params);
}

class UpdateCartQuantityParams {
  final int productId;
  final int quantity;
  UpdateCartQuantityParams(this.productId, this.quantity);
}

class UpdateCartQuantityUseCase implements UseCase<void, UpdateCartQuantityParams> {
  final CartRepository repository;
  UpdateCartQuantityUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(UpdateCartQuantityParams params) => repository.updateQuantity(params.productId, params.quantity);
}

class ClearCartUseCase implements UseCase<void, NoParams> {
  final CartRepository repository;
  ClearCartUseCase(this.repository);
  @override
  Future<Either<Failure, void>> call(NoParams params) => repository.clearCart();
}
