// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_version.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ItemVersion _$ItemVersionFromJson(Map<String, dynamic> json) {
  return _ItemVersion.fromJson(json);
}

/// @nodoc
mixin _$ItemVersion {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  ItemContent get content => throw _privateConstructorUsedError;

  /// Serializes this ItemVersion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemVersion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemVersionCopyWith<ItemVersion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemVersionCopyWith<$Res> {
  factory $ItemVersionCopyWith(
          ItemVersion value, $Res Function(ItemVersion) then) =
      _$ItemVersionCopyWithImpl<$Res, ItemVersion>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'created_at') String createdAt,
      String source,
      ItemContent content});

  $ItemContentCopyWith<$Res> get content;
}

/// @nodoc
class _$ItemVersionCopyWithImpl<$Res, $Val extends ItemVersion>
    implements $ItemVersionCopyWith<$Res> {
  _$ItemVersionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemVersion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? source = null,
    Object? content = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as ItemContent,
    ) as $Val);
  }

  /// Create a copy of ItemVersion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ItemContentCopyWith<$Res> get content {
    return $ItemContentCopyWith<$Res>(_value.content, (value) {
      return _then(_value.copyWith(content: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemVersionImplCopyWith<$Res>
    implements $ItemVersionCopyWith<$Res> {
  factory _$$ItemVersionImplCopyWith(
          _$ItemVersionImpl value, $Res Function(_$ItemVersionImpl) then) =
      __$$ItemVersionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'created_at') String createdAt,
      String source,
      ItemContent content});

  @override
  $ItemContentCopyWith<$Res> get content;
}

/// @nodoc
class __$$ItemVersionImplCopyWithImpl<$Res>
    extends _$ItemVersionCopyWithImpl<$Res, _$ItemVersionImpl>
    implements _$$ItemVersionImplCopyWith<$Res> {
  __$$ItemVersionImplCopyWithImpl(
      _$ItemVersionImpl _value, $Res Function(_$ItemVersionImpl) _then)
      : super(_value, _then);

  /// Create a copy of ItemVersion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? source = null,
    Object? content = null,
  }) {
    return _then(_$ItemVersionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as ItemContent,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemVersionImpl implements _ItemVersion {
  const _$ItemVersionImpl(
      {required this.id,
      @JsonKey(name: 'created_at') required this.createdAt,
      required this.source,
      required this.content});

  factory _$ItemVersionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemVersionImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  final String source;
  @override
  final ItemContent content;

  @override
  String toString() {
    return 'ItemVersion(id: $id, createdAt: $createdAt, source: $source, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemVersionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, createdAt, source, content);

  /// Create a copy of ItemVersion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemVersionImplCopyWith<_$ItemVersionImpl> get copyWith =>
      __$$ItemVersionImplCopyWithImpl<_$ItemVersionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemVersionImplToJson(
      this,
    );
  }
}

abstract class _ItemVersion implements ItemVersion {
  const factory _ItemVersion(
      {required final String id,
      @JsonKey(name: 'created_at') required final String createdAt,
      required final String source,
      required final ItemContent content}) = _$ItemVersionImpl;

  factory _ItemVersion.fromJson(Map<String, dynamic> json) =
      _$ItemVersionImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  String get source;
  @override
  ItemContent get content;

  /// Create a copy of ItemVersion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemVersionImplCopyWith<_$ItemVersionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
