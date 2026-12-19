import 'dart:convert';

import 'package:hive/hive.dart';

import '../models/product_model.dart';

abstract interface class ProductLocalDataSource {
  Stream<List<ProductModel>> watchProducts();
  Future<void> cacheProducts(List<ProductModel> products);
  Future<ProductModel?> getProductById(int id);
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final Box<String> box;
  ProductLocalDataSourceImpl(this.box);

  List<ProductModel> _getAllSorted() {
    final products = box.values
        .map(
          (jsonStr) => ProductModel.fromJson(
            jsonDecode(jsonStr) as Map<String, dynamic>,
          ),
        )
        .toList();
    products.sort((a, b) => a.id.compareTo(b.id));
    return products;
  }

  @override
  Stream<List<ProductModel>> watchProducts() async* {
    yield _getAllSorted();
    await for (final _ in box.watch()) {
      yield _getAllSorted();
    }
  }

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    final entries = {
      for (final p in products) p.id.toString(): jsonEncode(p.toJson()),
    };
    await box.putAll(entries);
  }

  @override
  Future<ProductModel?> getProductById(int id) async {
    final jsonStr = box.get(id.toString());
    if (jsonStr == null) return null;
    return ProductModel.fromJson(jsonDecode(jsonStr) as Map<String, dynamic>);
  }
}
