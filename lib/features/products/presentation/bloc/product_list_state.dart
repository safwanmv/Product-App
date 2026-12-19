import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product.dart';

part 'product_list_state.freezed.dart';

enum ProductListStatus { initial, loading, loaded, empty, error }

@freezed
abstract class ProductListState with _$ProductListState {
  const factory ProductListState({
    @Default(ProductListStatus.initial) ProductListStatus status,
    @Default([]) List<Product> products,
    @Default(false) bool isLoadingMore,
    @Default(true) bool hasMore,
    @Default(0) int total,
    String? errorMessage,
  }) = _ProductListState;
}
