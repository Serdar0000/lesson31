// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Product_Dto _$Product_DtoFromJson(Map<String, dynamic> json) {
  return _Product_Dto.fromJson(json);
}

/// @nodoc
mixin _$Product_Dto {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Product_Dto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Product_Dto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $Product_DtoCopyWith<Product_Dto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Product_DtoCopyWith<$Res> {
  factory $Product_DtoCopyWith(
    Product_Dto value,
    $Res Function(Product_Dto) then,
  ) = _$Product_DtoCopyWithImpl<$Res, Product_Dto>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    double price,
    String? imageUrl,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$Product_DtoCopyWithImpl<$Res, $Val extends Product_Dto>
    implements $Product_DtoCopyWith<$Res> {
  _$Product_DtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Product_Dto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? price = null,
    Object? imageUrl = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$Product_DtoImplCopyWith<$Res>
    implements $Product_DtoCopyWith<$Res> {
  factory _$$Product_DtoImplCopyWith(
    _$Product_DtoImpl value,
    $Res Function(_$Product_DtoImpl) then,
  ) = __$$Product_DtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    double price,
    String? imageUrl,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$Product_DtoImplCopyWithImpl<$Res>
    extends _$Product_DtoCopyWithImpl<$Res, _$Product_DtoImpl>
    implements _$$Product_DtoImplCopyWith<$Res> {
  __$$Product_DtoImplCopyWithImpl(
    _$Product_DtoImpl _value,
    $Res Function(_$Product_DtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Product_Dto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? price = null,
    Object? imageUrl = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$Product_DtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$Product_DtoImpl implements _Product_Dto {
  const _$Product_DtoImpl({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.imageUrl,
    this.createdAt,
  });

  factory _$Product_DtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$Product_DtoImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final double price;
  @override
  final String? imageUrl;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Product_Dto(id: $id, name: $name, description: $description, price: $price, imageUrl: $imageUrl, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Product_DtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    price,
    imageUrl,
    createdAt,
  );

  /// Create a copy of Product_Dto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$Product_DtoImplCopyWith<_$Product_DtoImpl> get copyWith =>
      __$$Product_DtoImplCopyWithImpl<_$Product_DtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Product_DtoImplToJson(this);
  }
}

abstract class _Product_Dto implements Product_Dto {
  const factory _Product_Dto({
    required final String id,
    required final String name,
    final String? description,
    required final double price,
    final String? imageUrl,
    final DateTime? createdAt,
  }) = _$Product_DtoImpl;

  factory _Product_Dto.fromJson(Map<String, dynamic> json) =
      _$Product_DtoImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  double get price;
  @override
  String? get imageUrl;
  @override
  DateTime? get createdAt;

  /// Create a copy of Product_Dto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$Product_DtoImplCopyWith<_$Product_DtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
