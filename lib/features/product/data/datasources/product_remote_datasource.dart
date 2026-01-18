import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import 'models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductDetails(int id);
  Future<List<String>> getCategories();
  Future<List<ProductModel>> getProductsByCategory(String category);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioClient dioClient;

  ProductRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dioClient.dio.get('/products');
      return (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } on DioException {
      throw ServerException("Failed to fetch products");
    }
  }

  @override
  Future<ProductModel> getProductDetails(int id) async {
    try {
      final response = await dioClient.dio.get('/products/$id');
      return ProductModel.fromJson(response.data);
    } on DioException {
      throw ServerException("Failed to fetch product details");
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final response = await dioClient.dio.get('/products/categories');
      return List<String>.from(response.data);
    } on DioException {
      throw ServerException("Failed to fetch categories");
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await dioClient.dio.get('/products/category/$category');
      return (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } on DioException {
      throw ServerException("Failed to fetch products by category");
    }
  }
}
