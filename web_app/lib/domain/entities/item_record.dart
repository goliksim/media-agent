import 'package:freezed_annotation/freezed_annotation.dart';

import 'item_content.dart';
import 'item_version.dart';

part 'item_record.freezed.dart';
part 'item_record.g.dart';

@freezed
abstract class ItemRecord with _$ItemRecord {
  const factory ItemRecord({
    required String id,
    @JsonKey(name: 'database_id') required String databaseId,
    required String title,
    required String body,
    required List<String> tags,
    required String status,
    @JsonKey(name: 'notion_status') required String notionStatus,
    @JsonKey(name: 'notion_url') required String notionUrl,
    required ItemContent content,
    required List<ItemVersion> versions,
    @JsonKey(name: 'publish_log')
    required List<Map<String, dynamic>> publishLog,
    @JsonKey(name: 'publish_date') String? publishDate,
  }) = _ItemRecord;

  factory ItemRecord.fromJson(Map<String, dynamic> json) =>
      _$ItemRecordFromJson(json);
}
