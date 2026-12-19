import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_local_product_by_id.dart';

part 'product_detail_cubit.freezed.dart';

@freezed
sealed class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState.initial() = ProductDetailInitial;
  const factory ProductDetailState.loading() = ProductDetailLoading;
  const factory ProductDetailState.loaded(Product product) =
      ProductDetailLoaded;
  const factory ProductDetailState.notFound() = ProductDetailNotFound;
  const factory ProductDetailState.error(String message) = ProductDetailError;
}

class ProductDetailCubit extends Cubit<ProductDetailState> {
  final GetLocalProductById _getLocalProductById;

  ProductDetailCubit(this._getLocalProductById)
    : super(const ProductDetailState.initial());

  Future<void> loadProduct(int id) async {
    emit(const ProductDetailState.loading());
    try {
      final product = await _getLocalProductById(id);
      if (product == null) {
        emit(const ProductDetailState.notFound());
      } else {
        emit(ProductDetailState.loaded(product));
      }
    } on Failures catch (f) {
      emit(ProductDetailState.error(f.message));
    }
  }
}
