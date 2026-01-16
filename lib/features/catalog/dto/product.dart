import 'package:json_annotation/json_annotation.dart';

part 'product.g.dart';

@JsonSerializable(explicitToJson: true)
class ListProductsResponseDto {
  final ListProductsDataDto? data;

  const ListProductsResponseDto({this.data});

  factory ListProductsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ListProductsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ListProductsResponseDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ListProductsDataDto {
  final ListProductsDto listProducts;

  const ListProductsDataDto({required this.listProducts});

  factory ListProductsDataDto.fromJson(Map<String, dynamic> json) =>
      _$ListProductsDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ListProductsDataDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ListProductsDto {
  final PaginationDto pagination;
  final List<ProductItemDto> items;

  const ListProductsDto({
    required this.pagination,
    required this.items,
  });

  factory ListProductsDto.fromJson(Map<String, dynamic> json) =>
      _$ListProductsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ListProductsDtoToJson(this);
}

@JsonSerializable()
class PaginationDto {
  final int limit;
  final int page;
  final int total;
  final int totalPages;

  const PaginationDto({
    required this.limit,
    required this.page,
    required this.total,
    required this.totalPages,
  });

  factory PaginationDto.fromJson(Map<String, dynamic> json) =>
      _$PaginationDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationDtoToJson(this);
}

@JsonSerializable()
class ProductItemDto {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String displayPrice;

  const ProductItemDto({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.displayPrice,
  });

  factory ProductItemDto.fromJson(Map<String, dynamic> json) =>
      _$ProductItemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProductItemDtoToJson(this);
}
