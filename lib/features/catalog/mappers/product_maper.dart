
// sửa type này theo đúng generated class của bạn:

import 'package:flutter_starter/features/catalog/dto/product.dart';
import 'package:flutter_starter/features/catalog/models/product_model.dart';

extension ProductMapper on ProductItemDto {
  ProductModel toModel() {
    return ProductModel(
      id: id,
      title: title,
      price: double.tryParse(displayPrice) ?? 0,
      image: thumbnailUrl,
    );
  }
}
