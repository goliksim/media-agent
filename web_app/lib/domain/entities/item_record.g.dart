// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemRecordImpl _$$ItemRecordImplFromJson(Map<String, dynamic> json) =>
    _$ItemRecordImpl(
      id: json['id'] as String,
      databaseId: json['database_id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      status: json['status'] as String,
      notionStatus: json['notion_status'] as String,
      notionUrl: json['notion_url'] as String,
      content: ItemContent.fromJson(json['content'] as Map<String, dynamic>),
      versions: (json['versions'] as List<dynamic>)
          .map((e) => ItemVersion.fromJson(e as Map<String, dynamic>))
          .toList(),
      publishLog: (json['publish_log'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
      publishDate: json['publish_date'] as String?,
    );

Map<String, dynamic> _$$ItemRecordImplToJson(_$ItemRecordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'database_id': instance.databaseId,
      'title': instance.title,
      'body': instance.body,
      'tags': instance.tags,
      'status': instance.status,
      'notion_status': instance.notionStatus,
      'notion_url': instance.notionUrl,
      'content': instance.content,
      'versions': instance.versions,
      'publish_log': instance.publishLog,
      'publish_date': instance.publishDate,
    };
