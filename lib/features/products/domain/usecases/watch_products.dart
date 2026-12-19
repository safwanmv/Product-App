import 'package:products/features/products/domain/entities/product.dart';
import 'package:products/features/products/domain/repositories/product_repository.dart';

class WatchProducts {
  final ProductRepository repository;
  WatchProducts(this.repository);
  Stream<List<Product>> call() => repository.watchProducts();
}
