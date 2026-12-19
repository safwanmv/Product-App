import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/fetch_products.dart';
import '../../domain/usecases/watch_products.dart';
import 'product_list_event.dart';
import 'product_list_state.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  static const int _pageSize = 10;

  final WatchProducts _watchProducts;
  final FetchProducts _fetchProducts;
  StreamSubscription<List<Product>>? _productsSubscription;

  ProductListBloc({
    required WatchProducts watchProducts,
    required FetchProducts fetchProducts,
  }) : _watchProducts = watchProducts,
       _fetchProducts = fetchProducts,
       super(const ProductListState()) {
    on<ProductListEvent>((event, emit) async {
      switch (event) {
        case Started():
          await _onStarted(emit);
        case LoadMore():
          await _onLoadMore(emit);
        case Refresh():
          await _onRefresh(emit);
        case ProductsUpdated(:final products):
          await _onProductsUpdated(products, emit);
      }
    });
  }

  Future<void> _onStarted(Emitter<ProductListState> emit) async {
    emit(state.copyWith(status: ProductListStatus.loading, errorMessage: null));

    await _productsSubscription?.cancel();
    _productsSubscription = _watchProducts().listen(
      (products) => add(ProductListEvent.productsUpdated(products)),
    );

    await _fetchPage(skip: 0, emit: emit);
  }

  Future<void> _onLoadMore(Emitter<ProductListState> emit) async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    await _fetchPage(skip: state.products.length, emit: emit);
  }

  Future<void> _onRefresh(Emitter<ProductListState> emit) async {
    emit(state.copyWith(errorMessage: null));
    await _fetchPage(skip: 0, emit: emit);
  }

  Future<void> _fetchPage({
    required int skip,
    required Emitter<ProductListState> emit,
  }) async {
    try {
      final total = await _fetchProducts(limit: _pageSize, skip: skip);
      final hasMore = (skip + _pageSize) < total;
      emit(
        state.copyWith(total: total, hasMore: hasMore, isLoadingMore: false),
      );
    } on Failures catch (f) {
      emit(
        state.copyWith(
          status: state.products.isEmpty
              ? ProductListStatus.error
              : ProductListStatus.loaded,
          isLoadingMore: false,
          errorMessage: f.message,
        ),
      );
    }
  }

  Future<void> _onProductsUpdated(
    List<Product> products,
    Emitter<ProductListState> emit,
  ) async {
    if (products.isEmpty && state.status == ProductListStatus.loading) return;

    emit(
      state.copyWith(
        products: products,
        status: products.isEmpty
            ? ProductListStatus.empty
            : ProductListStatus.loaded,
        hasMore: state.total == 0 ? true : products.length < state.total,
      ),
    );
  }

  @override
  Future<void> close() {
    _productsSubscription?.cancel();
    return super.close();
  }
}
