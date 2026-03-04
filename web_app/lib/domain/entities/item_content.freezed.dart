// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_content.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ItemContent _$ItemContentFromJson(Map<String, dynamic> json) {
  return _ItemContent.fromJson(json);
}

/// @nodoc
mixin _$ItemContent {
  String get threads => throw _privateConstructorUsedError;
  String get linkedin => throw _privateConstructorUsedError;
  String get telegram => throw _privateConstructorUsedError;
  String get habr => throw _privateConstructorUsedError;
  String get medium => throw _privateConstructorUsedError;

  /// Serializes this ItemContent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemContentCopyWith<ItemContent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemContentCopyWith<$Res> {
  factory $ItemContentCopyWith(
          ItemContent value, $Res Function(ItemContent) then) =
      _$ItemContentCopyWithImpl<$Res, ItemContent>;
  @useResult
  $Res call(
      {String threads,
      String linkedin,
      String telegram,
      String habr,
      String medium});
}

/// @nodoc
class _$ItemContentCopyWithImpl<$Res, $Val extends ItemContent>
    implements $ItemContentCopyWith<$Res> {
  _$ItemContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? threads = null,
    Object? linkedin = null,
    Object? telegram = null,
    Object? habr = null,
    Object? medium = null,
  }) {
    return _then(_value.copyWith(
      threads: null == threads
          ? _value.threads
          : threads // ignore: cast_nullable_to_non_nullable
              as String,
      linkedin: null == linkedin
          ? _value.linkedin
          : linkedin // ignore: cast_nullable_to_non_nullable
              as String,
      telegram: null == telegram
          ? _value.telegram
          : telegram // ignore: cast_nullable_to_non_nullable
              as String,
      habr: null == habr
          ? _value.habr
          : habr // ignore: cast_nullable_to_non_nullable
              as String,
      medium: null == medium
          ? _value.medium
          : medium // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ItemContentImplCopyWith<$Res>
    implements $ItemContentCopyWith<$Res> {
  factory _$$ItemContentImplCopyWith(
          _$ItemContentImpl value, $Res Function(_$ItemContentImpl) then) =
      __$$ItemContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String threads,
      String linkedin,
      String telegram,
      String habr,
      String medium});
}

/// @nodoc
class __$$ItemContentImplCopyWithImpl<$Res>
    extends _$ItemContentCopyWithImpl<$Res, _$ItemContentImpl>
    implements _$$ItemContentImplCopyWith<$Res> {
  __$$ItemContentImplCopyWithImpl(
      _$ItemContentImpl _value, $Res Function(_$ItemContentImpl) _then)
      : super(_value, _then);

  /// Create a copy of ItemContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? threads = null,
    Object? linkedin = null,
    Object? telegram = null,
    Object? habr = null,
    Object? medium = null,
  }) {
    return _then(_$ItemContentImpl(
      threads: null == threads
          ? _value.threads
          : threads // ignore: cast_nullable_to_non_nullable
              as String,
      linkedin: null == linkedin
          ? _value.linkedin
          : linkedin // ignore: cast_nullable_to_non_nullable
              as String,
      telegram: null == telegram
          ? _value.telegram
          : telegram // ignore: cast_nullable_to_non_nullable
              as String,
      habr: null == habr
          ? _value.habr
          : habr // ignore: cast_nullable_to_non_nullable
              as String,
      medium: null == medium
          ? _value.medium
          : medium // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemContentImpl implements _ItemContent {
  const _$ItemContentImpl(
      {this.threads = '',
      this.linkedin = '',
      this.telegram = '',
      this.habr = '',
      this.medium = ''});

  factory _$ItemContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemContentImplFromJson(json);

  @override
  @JsonKey()
  final String threads;
  @override
  @JsonKey()
  final String linkedin;
  @override
  @JsonKey()
  final String telegram;
  @override
  @JsonKey()
  final String habr;
  @override
  @JsonKey()
  final String medium;

  @override
  String toString() {
    return 'ItemContent(threads: $threads, linkedin: $linkedin, telegram: $telegram, habr: $habr, medium: $medium)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemContentImpl &&
            (identical(other.threads, threads) || other.threads == threads) &&
            (identical(other.linkedin, linkedin) ||
                other.linkedin == linkedin) &&
            (identical(other.telegram, telegram) ||
                other.telegram == telegram) &&
            (identical(other.habr, habr) || other.habr == habr) &&
            (identical(other.medium, medium) || other.medium == medium));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, threads, linkedin, telegram, habr, medium);

  /// Create a copy of ItemContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemContentImplCopyWith<_$ItemContentImpl> get copyWith =>
      __$$ItemContentImplCopyWithImpl<_$ItemContentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemContentImplToJson(
      this,
    );
  }
}

abstract class _ItemContent implements ItemContent {
  const factory _ItemContent(
      {final String threads,
      final String linkedin,
      final String telegram,
      final String habr,
      final String medium}) = _$ItemContentImpl;

  factory _ItemContent.fromJson(Map<String, dynamic> json) =
      _$ItemContentImpl.fromJson;

  @override
  String get threads;
  @override
  String get linkedin;
  @override
  String get telegram;
  @override
  String get habr;
  @override
  String get medium;

  /// Create a copy of ItemContent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemContentImplCopyWith<_$ItemContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
