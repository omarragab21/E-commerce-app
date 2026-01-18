import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import 'product_entity.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<Either<Failure, ProductEntity>> getProductDetails(int id);
  Future<Either<Failure, List<String>>> getCategories();
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(String category);
}
