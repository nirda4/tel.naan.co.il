import 'package:json_annotation/json_annotation.dart';

part 'product.g.dart';

@JsonSerializable()
class Product {
  final int id;
  final String name;
  final String? description;
  final double price;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'stock_quantity')
  final int stockQuantity;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'created_by')
  final int? createdBy;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final Category? category;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.categoryId,
    required this.stockQuantity,
    required this.isActive,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

@JsonSerializable()
class Category {
  final int id;
  final String name;
  final String? description;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  Category({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class ProductCreate {
  final String name;
  final String? description;
  final double price;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'stock_quantity')
  final int stockQuantity;

  ProductCreate({
    required this.name,
    this.description,
    required this.price,
    this.categoryId,
    required this.stockQuantity,
  });

  factory ProductCreate.fromJson(Map<String, dynamic> json) => _$ProductCreateFromJson(json);
  Map<String, dynamic> toJson() => _$ProductCreateToJson(this);
}
