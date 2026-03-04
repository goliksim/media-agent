import 'package:freezed_annotation/freezed_annotation.dart';

import 'item_content.dart';

part 'item_version.freezed.dart';
part 'item_version.g.dart';

@freezed
abstract class ItemVersion with _$ItemVersion {
  const factory ItemVersion({
    required String id,
    @JsonKey(name: 'created_at') required String createdAt,
    required String source,
    required ItemContent content,
  }) = _ItemVersion;

  factory ItemVersion.fromJson(Map<String, dynamic> json) =>
      _$ItemVersionFromJson(json);
}
