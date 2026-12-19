import 'package:dio/dio.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_mapper.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Stream<List<Product>> watchProducts() {
    return localDataSource.watchProducts().map(
      (models) => models.map((m) => m.toEntity()).toList(),
    );
  }

  @override
  Future<int> fetchAndCacheProducts({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await remoteDataSource.fetchProducts(
        limit: limit,
        skip: skip,
      );
      await localDataSource.cacheProducts(response.products);
      return response.total;
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Network error occurred');
    } catch (e) {
      throw CacheFailure('Failed to store products: $e');
    }
  }

  @override
  Future<Product?> getProductByIdFromLocal(int id) async {
    try {
      final model = await localDataSource.getProductById(id);
      return model?.toEntity();
    } catch (e) {
      throw CacheFailure('Failed to read local product: $e');
    }
  }
}
