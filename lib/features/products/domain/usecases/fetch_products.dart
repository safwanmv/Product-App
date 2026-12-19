import 'package:products/features/products/domain/repositories/product_repository.dart';

class FetchProducts {
  final ProductRepository repository;
  FetchProducts(this.repository);
  Future<int> call({required int limit, required int skip}) {
    return repository.fetchAndCacheProducts(limit: limit, skip: skip);
  }
}
