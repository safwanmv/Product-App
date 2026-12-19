// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent()';
}


}

/// @nodoc
class $ProductListEventCopyWith<$Res>  {
$ProductListEventCopyWith(ProductListEvent _, $Res Function(ProductListEvent) __);
}


/// Adds pattern-matching-related methods to [ProductListEvent].
extension ProductListEventPatterns on ProductListEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( LoadMore value)?  loadMore,TResult Function( Refresh value)?  refresh,TResult Function( ProductsUpdated value)?  productsUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case LoadMore() when loadMore != null:
return loadMore(_that);case Refresh() when refresh != null:
return refresh(_that);case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( LoadMore value)  loadMore,required TResult Function( Refresh value)  refresh,required TResult Function( ProductsUpdated value)  productsUpdated,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case LoadMore():
return loadMore(_that);case Refresh():
return refresh(_that);case ProductsUpdated():
return productsUpdated(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( LoadMore value)?  loadMore,TResult? Function( Refresh value)?  refresh,TResult? Function( ProductsUpdated value)?  productsUpdated,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case LoadMore() when loadMore != null:
return loadMore(_that);case Refresh() when refresh != null:
return refresh(_that);case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  loadMore,TResult Function()?  refresh,TResult Function( List<Product> products)?  productsUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case LoadMore() when loadMore != null:
return loadMore();case Refresh() when refresh != null:
return refresh();case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that.products);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  loadMore,required TResult Function()  refresh,required TResult Function( List<Product> products)  productsUpdated,}) {final _that = this;
switch (_that) {
case Started():
return started();case LoadMore():
return loadMore();case Refresh():
return refresh();case ProductsUpdated():
return productsUpdated(_that.products);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  loadMore,TResult? Function()?  refresh,TResult? Function( List<Product> products)?  productsUpdated,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case LoadMore() when loadMore != null:
return loadMore();case Refresh() when refresh != null:
return refresh();case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that.products);case _:
  return null;

}
}

}

/// @nodoc


class Started implements ProductListEvent {
  const Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.started()';
}


}




/// @nodoc


class LoadMore implements ProductListEvent {
  const LoadMore();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.loadMore()';
}


}




/// @nodoc


class Refresh implements ProductListEvent {
  const Refresh();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductListEvent.refresh()';
}


}




/// @nodoc


class ProductsUpdated implements ProductListEvent {
  const ProductsUpdated( List<Product> products): _products = products;
  

 final  List<Product> _products;
 List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsUpdatedCopyWith<ProductsUpdated> get copyWith => _$ProductsUpdatedCopyWithImpl<ProductsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsUpdated&&const DeepCollectionEquality().equals(other.products, _products));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'ProductListEvent.productsUpdated(products: $products)';
}


}

/// @nodoc
abstract mixin class $ProductsUpdatedCopyWith<$Res> implements $ProductListEventCopyWith<$Res> {
  factory $ProductsUpdatedCopyWith(ProductsUpdated value, $Res Function(ProductsUpdated) _then) = _$ProductsUpdatedCopyWithImpl;
@useResult
$Res call({
 List<Product> products
});




}
/// @nodoc
class _$ProductsUpdatedCopyWithImpl<$Res>
    implements $ProductsUpdatedCopyWith<$Res> {
  _$ProductsUpdatedCopyWithImpl(this._self, this._then);

  final ProductsUpdated _self;
  final $Res Function(ProductsUpdated) _then;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(ProductsUpdated(
null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,
  ));
}


}

// dart format on
