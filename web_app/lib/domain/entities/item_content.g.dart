// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemContentImpl _$$ItemContentImplFromJson(Map<String, dynamic> json) =>
    _$ItemContentImpl(
      threads: json['threads'] as String? ?? '',
      linkedin: json['linkedin'] as String? ?? '',
      telegram: json['telegram'] as String? ?? '',
      habr: json['habr'] as String? ?? '',
      medium: json['medium'] as String? ?? '',
    );

Map<String, dynamic> _$$ItemContentImplToJson(_$ItemContentImpl instance) =>
    <String, dynamic>{
      'threads': instance.threads,
      'linkedin': instance.linkedin,
      'telegram': instance.telegram,
      'habr': instance.habr,
      'medium': instance.medium,
    };
