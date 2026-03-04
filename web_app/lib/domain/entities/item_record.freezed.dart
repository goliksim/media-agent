// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ItemRecord _$ItemRecordFromJson(Map<String, dynamic> json) {
  return _ItemRecord.fromJson(json);
}

/// @nodoc
mixin _$ItemRecord {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'database_id')
  String get databaseId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'notion_status')
  String get notionStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'notion_url')
  String get notionUrl => throw _privateConstructorUsedError;
  ItemContent get content => throw _privateConstructorUsedError;
  List<ItemVersion> get versions => throw _privateConstructorUsedError;
  @JsonKey(name: 'publish_log')
  List<Map<String, dynamic>> get publishLog =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'publish_date')
  String? get publishDate => throw _privateConstructorUsedError;

  /// Serializes this ItemRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemRecordCopyWith<ItemRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemRecordCopyWith<$Res> {
  factory $ItemRecordCopyWith(
          ItemRecord value, $Res Function(ItemRecord) then) =
      _$ItemRecordCopyWithImpl<$Res, ItemRecord>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'database_id') String databaseId,
      String title,
      String body,
      List<String> tags,
      String status,
      @JsonKey(name: 'notion_status') String notionStatus,
      @JsonKey(name: 'notion_url') String notionUrl,
      ItemContent content,
      List<ItemVersion> versions,
      @JsonKey(name: 'publish_log') List<Map<String, dynamic>> publishLog,
      @JsonKey(name: 'publish_date') String? publishDate});

  $ItemContentCopyWith<$Res> get content;
}

/// @nodoc
class _$ItemRecordCopyWithImpl<$Res, $Val extends ItemRecord>
    implements $ItemRecordCopyWith<$Res> {
  _$ItemRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? databaseId = null,
    Object? title = null,
    Object? body = null,
    Object? tags = null,
    Object? status = null,
    Object? notionStatus = null,
    Object? notionUrl = null,
    Object? content = null,
    Object? versions = null,
    Object? publishLog = null,
    Object? publishDate = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      databaseId: null == databaseId
          ? _value.databaseId
          : databaseId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notionStatus: null == notionStatus
          ? _value.notionStatus
          : notionStatus // ignore: cast_nullable_to_non_nullable
              as String,
      notionUrl: null == notionUrl
          ? _value.notionUrl
          : notionUrl // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as ItemContent,
      versions: null == versions
          ? _value.versions
          : versions // ignore: cast_nullable_to_non_nullable
              as List<ItemVersion>,
      publishLog: null == publishLog
          ? _value.publishLog
          : publishLog // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      publishDate: freezed == publishDate
          ? _value.publishDate
          : publishDate // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of ItemRecord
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
abstract class _$$ItemRecordImplCopyWith<$Res>
    implements $ItemRecordCopyWith<$Res> {
  factory _$$ItemRecordImplCopyWith(
          _$ItemRecordImpl value, $Res Function(_$ItemRecordImpl) then) =
      __$$ItemRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'database_id') String databaseId,
      String title,
      String body,
      List<String> tags,
      String status,
      @JsonKey(name: 'notion_status') String notionStatus,
      @JsonKey(name: 'notion_url') String notionUrl,
      ItemContent content,
      List<ItemVersion> versions,
      @JsonKey(name: 'publish_log') List<Map<String, dynamic>> publishLog,
      @JsonKey(name: 'publish_date') String? publishDate});

  @override
  $ItemContentCopyWith<$Res> get content;
}

/// @nodoc
class __$$ItemRecordImplCopyWithImpl<$Res>
    extends _$ItemRecordCopyWithImpl<$Res, _$ItemRecordImpl>
    implements _$$ItemRecordImplCopyWith<$Res> {
  __$$ItemRecordImplCopyWithImpl(
      _$ItemRecordImpl _value, $Res Function(_$ItemRecordImpl) _then)
      : super(_value, _then);

  /// Create a copy of ItemRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? databaseId = null,
    Object? title = null,
    Object? body = null,
    Object? tags = null,
    Object? status = null,
    Object? notionStatus = null,
    Object? notionUrl = null,
    Object? content = null,
    Object? versions = null,
    Object? publishLog = null,
    Object? publishDate = freezed,
  }) {
    return _then(_$ItemRecordImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      databaseId: null == databaseId
          ? _value.databaseId
          : databaseId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notionStatus: null == notionStatus
          ? _value.notionStatus
          : notionStatus // ignore: cast_nullable_to_non_nullable
              as String,
      notionUrl: null == notionUrl
          ? _value.notionUrl
          : notionUrl // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as ItemContent,
      versions: null == versions
          ? _value._versions
          : versions // ignore: cast_nullable_to_non_nullable
              as List<ItemVersion>,
      publishLog: null == publishLog
          ? _value._publishLog
          : publishLog // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      publishDate: freezed == publishDate
          ? _value.publishDate
          : publishDate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemRecordImpl implements _ItemRecord {
  const _$ItemRecordImpl(
      {required this.id,
      @JsonKey(name: 'database_id') required this.databaseId,
      required this.title,
      required this.body,
      required final List<String> tags,
      required this.status,
      @JsonKey(name: 'notion_status') required this.notionStatus,
      @JsonKey(name: 'notion_url') required this.notionUrl,
      required this.content,
      required final List<ItemVersion> versions,
      @JsonKey(name: 'publish_log')
      required final List<Map<String, dynamic>> publishLog,
      @JsonKey(name: 'publish_date') this.publishDate})
      : _tags = tags,
        _versions = versions,
        _publishLog = publishLog;

  factory _$ItemRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemRecordImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'database_id')
  final String databaseId;
  @override
  final String title;
  @override
  final String body;
  final List<String> _tags;
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String status;
  @override
  @JsonKey(name: 'notion_status')
  final String notionStatus;
  @override
  @JsonKey(name: 'notion_url')
  final String notionUrl;
  @override
  final ItemContent content;
  final List<ItemVersion> _versions;
  @override
  List<ItemVersion> get versions {
    if (_versions is EqualUnmodifiableListView) return _versions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_versions);
  }

  final List<Map<String, dynamic>> _publishLog;
  @override
  @JsonKey(name: 'publish_log')
  List<Map<String, dynamic>> get publishLog {
    if (_publishLog is EqualUnmodifiableListView) return _publishLog;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_publishLog);
  }

  @override
  @JsonKey(name: 'publish_date')
  final String? publishDate;

  @override
  String toString() {
    return 'ItemRecord(id: $id, databaseId: $databaseId, title: $title, body: $body, tags: $tags, status: $status, notionStatus: $notionStatus, notionUrl: $notionUrl, content: $content, versions: $versions, publishLog: $publishLog, publishDate: $publishDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.databaseId, databaseId) ||
                other.databaseId == databaseId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notionStatus, notionStatus) ||
                other.notionStatus == notionStatus) &&
            (identical(other.notionUrl, notionUrl) ||
                other.notionUrl == notionUrl) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._versions, _versions) &&
            const DeepCollectionEquality()
                .equals(other._publishLog, _publishLog) &&
            (identical(other.publishDate, publishDate) ||
                other.publishDate == publishDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      databaseId,
      title,
      body,
      const DeepCollectionEquality().hash(_tags),
      status,
      notionStatus,
      notionUrl,
      content,
      const DeepCollectionEquality().hash(_versions),
      const DeepCollectionEquality().hash(_publishLog),
      publishDate);

  /// Create a copy of ItemRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemRecordImplCopyWith<_$ItemRecordImpl> get copyWith =>
      __$$ItemRecordImplCopyWithImpl<_$ItemRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemRecordImplToJson(
      this,
    );
  }
}

abstract class _ItemRecord implements ItemRecord {
  const factory _ItemRecord(
          {required final String id,
          @JsonKey(name: 'database_id') required final String databaseId,
          required final String title,
          required final String body,
          required final List<String> tags,
          required final String status,
          @JsonKey(name: 'notion_status') required final String notionStatus,
          @JsonKey(name: 'notion_url') required final String notionUrl,
          required final ItemContent content,
          required final List<ItemVersion> versions,
          @JsonKey(name: 'publish_log')
          required final List<Map<String, dynamic>> publishLog,
          @JsonKey(name: 'publish_date') final String? publishDate}) =
      _$ItemRecordImpl;

  factory _ItemRecord.fromJson(Map<String, dynamic> json) =
      _$ItemRecordImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'database_id')
  String get databaseId;
  @override
  String get title;
  @override
  String get body;
  @override
  List<String> get tags;
  @override
  String get status;
  @override
  @JsonKey(name: 'notion_status')
  String get notionStatus;
  @override
  @JsonKey(name: 'notion_url')
  String get notionUrl;
  @override
  ItemContent get content;
  @override
  List<ItemVersion> get versions;
  @override
  @JsonKey(name: 'publish_log')
  List<Map<String, dynamic>> get publishLog;
  @override
  @JsonKey(name: 'publish_date')
  String? get publishDate;

  /// Create a copy of ItemRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemRecordImplCopyWith<_$ItemRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
