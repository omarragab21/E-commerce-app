import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/usecases/cart_usecases.dart';
import '../../../../core/usecase/usecase.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartItemsUseCase getCartItemsUseCase;
  final AddToCartUseCase addToCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final UpdateCartQuantityUseCase updateCartQuantityUseCase;
  final ClearCartUseCase clearCartUseCase;

  CartCubit({
    required this.getCartItemsUseCase,
    required this.addToCartUseCase,
    required this.removeFromCartUseCase,
    required this.updateCartQuantityUseCase,
    required this.clearCartUseCase,
  }) : super(CartInitial());

  Future<void> loadCart() async {
    emit(CartLoading());
    final result = await getCartItemsUseCase(NoParams());
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (items) => emit(CartLoaded(items)),
    );
  }

  Future<void> addToCart(CartItemEntity item) async {
    // Optimistic update or reload could depend on preference.
    // For now, reloading validation.
    final result = await addToCartUseCase(item);
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => loadCart(),
    );
  }

  Future<void> removeFromCart(int productId) async {
    final result = await removeFromCartUseCase(productId);
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => loadCart(),
    );
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    final result = await updateCartQuantityUseCase(UpdateCartQuantityParams(productId, quantity));
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => loadCart(),
    );
  }

  Future<void> clearCart() async {
    final result = await clearCartUseCase(NoParams());
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => loadCart(),
    );
  }
}
