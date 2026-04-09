import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:oura/features/search/domain/entities/product_details.dart';

part 'product_details_model.freezed.dart';
part 'product_details_model.g.dart';

@freezed
abstract class DimensionsModel with _$DimensionsModel {
  const factory DimensionsModel({
    required double width,
    required double height,
    required double depth,
  }) = _DimensionsModel;

  factory DimensionsModel.fromJson(Map<String, dynamic> json) => 
      _$DimensionsModelFromJson(json);
}

@freezed
abstract class ReviewModel with _$ReviewModel {
  const factory ReviewModel({
    required int rating,
    required String comment,
    required String date,
    required String reviewerName,
    required String reviewerEmail,
  }) = _ReviewModel;

  factory ReviewModel.fromJson(Map<String, dynamic> json) => 
      _$ReviewModelFromJson(json);
}

@freezed
abstract class ProductDetailsModel with _$ProductDetailsModel {
  const factory ProductDetailsModel({
    required int id,
    required String title,
    required String description,
    required double price,
    required double rating,
    required int stock,
    @Default('Unknown') String brand,
    required List<String> images,
    required double discountPercentage,
    required num weight, 
    required DimensionsModel dimensions, 
    required String warrantyInformation,
    required String shippingInformation,
    required String availabilityStatus,
    required List<ReviewModel> reviews, 
    required String returnPolicy,
  }) = _ProductDetailsModel;

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) => 
      _$ProductDetailsModelFromJson(json);
}

extension ProductDetailsModelX on ProductDetailsModel {
  ProductDetailsEntity toEntity() {
    return ProductDetailsEntity(
      id: id,
      title: title,
      description: description,
      price: price,
      rating: rating,
      stock: stock,
      brand: brand,
      images: images,
      discountPercentage: discountPercentage,
      availabilityStatus: availabilityStatus,
      weight: weight,
      warrantyInformation: warrantyInformation,
      shippingInformation: shippingInformation,
      returnPolicy: returnPolicy,
      dimensions: DimensionsEntity(
        width: dimensions.width,
        height: dimensions.height,
        depth: dimensions.depth,
      ),
      reviews: reviews.map((r) => ReviewEntity(
        rating: r.rating, 
        comment: r.comment, 
        reviewerName: r.reviewerName,
      )).toList(),
    );
  }
}