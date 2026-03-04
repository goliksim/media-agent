// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_version.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemVersionImpl _$$ItemVersionImplFromJson(Map<String, dynamic> json) =>
    _$ItemVersionImpl(
      id: json['id'] as String,
      createdAt: json['created_at'] as String,
      source: json['source'] as String,
      content: ItemContent.fromJson(json['content'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ItemVersionImplToJson(_$ItemVersionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'source': instance.source,
      'content': instance.content,
    };
