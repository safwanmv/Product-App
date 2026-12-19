import 'package:products/core/network/dio_client.dart';
import 'package:products/features/products/data/models/product_response_model.dart';

abstract interface class ProductRemoteDataSource {
  Future<ProductResponseModel> fetchProducts({
    required int limit,
    required int skip,
  });
}

class Productremoteimplementation implements ProductRemoteDataSource {
  final DioClient client;
  Productremoteimplementation(this.client);
  @override
  Future<ProductResponseModel> fetchProducts({
    required int limit,
    required int skip,
  }) async {
    final response = await client.dio.get(
      '/products',
      queryParameters: {'limit': limit, 'skip': skip},
    );
    return ProductResponseModel.fromJson(response.data as Map<String, dynamic>);
  }
}
