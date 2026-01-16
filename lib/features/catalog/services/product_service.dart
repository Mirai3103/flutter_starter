import 'package:flutter_starter/features/catalog/dto/product.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

const productsQuery = r'''
query ListProducts($input: ProductListInput) {
  listProducts(input: $input) {
    pagination {
      limit
      page
      total
      totalPages
    }
    items {
      id
      title
      thumbnailUrl
      displayPrice
    }
  }
}
''';

class ProductService {
  final GraphQLClient graphqlClient;
  ProductService({required this.graphqlClient});

  Future<ListProductsDataDto> getProducts({
    int page = 1,
    int limit = 10,
    String? search = '',
  }) async {
    final input = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (search != null && search.trim().isNotEmpty) 'q': search.trim(),
    };

    final res = await graphqlClient.query(
      QueryOptions(document: gql(productsQuery), variables: {'input': input}),
    );

    if (res.hasException) {
      print(res.exception);
      throw res.exception!;
    }
    return ListProductsDataDto.fromJson(res.data ?? {});
  }
}
