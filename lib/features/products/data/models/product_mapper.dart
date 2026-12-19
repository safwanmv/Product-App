import '../../domain/entities/product.dart';
import 'product_model.dart';

extension ProductModelMapper on ProductModel {
  Product toEntity() {
    return Product(
      id: id,
      title: title,
      description: description,
      category: category,
      price: price,
      discountPercentage: discountPercentage,
      rating: rating,
      stock: stock,
      tags: tags,
      brand: brand,
      warrantyInformation: warrantyInformation,
      shippingInformation: shippingInformation,
      availabilityStatus: availabilityStatus,
      reviews: reviews
          .map(
            (r) => ProductReview(
              rating: r.rating,
              comment: r.comment,
              date: r.date,
              reviewerName: r.reviewerName,
            ),
          )
          .toList(),
      images: images,
      thumbnail: thumbnail,
    );
  }
}
