import 'package:products/features/products/domain/entities/product.dart';
import 'package:products/features/products/domain/repositories/product_repository.dart';

class GetLocalProductById {
  final ProductRepository repository;
  GetLocalProductById(this.repository);
  Future<Product?> call(int id) => repository.getProductByIdFromLocal(id);
}
