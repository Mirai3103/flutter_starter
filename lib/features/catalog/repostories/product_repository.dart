import 'package:flutter_starter/features/catalog/mappers/product_maper.dart';
import 'package:flutter_starter/features/catalog/models/product_model.dart';
import 'package:flutter_starter/features/catalog/services/product_service.dart';
import 'package:flutter_starter/features/shared/models/paged.dart';

class ProductRepository {
  final ProductService productService;
  ProductRepository(this.productService);

  Future<Paged<ProductModel>> getProducts({
    int page = 1,
    int limit = 10,
    String? search
  }) async {
    final res = await productService.getProducts();
    return Paged(
      items:
          res.listProducts.items.map((e) => e.toModel()).toList(),
      page: res.listProducts.pagination.page,
      size: res.listProducts.pagination.limit ,
      totalElements: res.listProducts.pagination.total ,
      totalPages: res.listProducts.pagination.totalPages,
    );
  }
}
