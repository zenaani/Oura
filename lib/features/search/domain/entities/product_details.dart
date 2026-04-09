class DimensionsEntity {
  final double width;
  final double height;
  final double depth;

  const DimensionsEntity({
    required this.width,
    required this.height,
    required this.depth,
  });
}

class ReviewEntity {
  final int rating;
  final String comment;
  final String reviewerName;

  const ReviewEntity({
    required this.rating, 
    required this.comment, 
    required this.reviewerName,
  });
}

class ProductDetailsEntity {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final String brand;
  final List<String> images;
  final double discountPercentage;
  final String availabilityStatus;
  final num weight; 
  final DimensionsEntity dimensions;
  final String warrantyInformation;
  final String shippingInformation;
  final String returnPolicy;
  final List<ReviewEntity> reviews;

  const ProductDetailsEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.images,
    required this.discountPercentage,
    required this.availabilityStatus,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.returnPolicy,
    required this.reviews,
  });
}