import 'package:products/features/products/domain/entities/product.dart';

abstract interface class ProductRepository {
  Stream<List<Product>> watchProducts();
  Future<int> fetchAndCacheProducts({required int limit, required int skip});
  Future<Product?> getProductByIdFromLocal(int id);
}
