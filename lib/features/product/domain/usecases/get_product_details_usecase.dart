import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductDetailsUseCase implements UseCase<ProductEntity, GetProductDetailsParams> {
  final ProductRepository repository;

  GetProductDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, ProductEntity>> call(GetProductDetailsParams params) async {
    return await repository.getProductDetails(params.id);
  }
}

class GetProductDetailsParams extends Equatable {
  final int id;

  const GetProductDetailsParams({required this.id});

  @override
  List<Object> get props => [id];
}
