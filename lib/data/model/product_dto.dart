import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

@freezed
class Product_Dto with _$Product_Dto {
  const factory Product_Dto({
    required String id,
    required String name,        
    String? description,
    required double price,       
    String? imageUrl,
    DateTime? createdAt,
  }) = _Product_Dto;

  factory Product_Dto.fromJson(Map<String, dynamic> json) =>
      _$Product_DtoFromJson(json);
}