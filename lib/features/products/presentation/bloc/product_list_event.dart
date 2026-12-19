import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product.dart';

part 'product_list_event.freezed.dart';

@freezed
sealed class ProductListEvent with _$ProductListEvent {
  const factory ProductListEvent.started() = Started;
  const factory ProductListEvent.loadMore() = LoadMore;
  const factory ProductListEvent.refresh() = Refresh;
  const factory ProductListEvent.productsUpdated(List<Product> products) =
      ProductsUpdated;
}
