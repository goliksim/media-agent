import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_content.freezed.dart';
part 'item_content.g.dart';

@freezed
abstract class ItemContent with _$ItemContent {
  const factory ItemContent({
    @Default('') String threads,
    @Default('') String linkedin,
    @Default('') String telegram,
    @Default('') String habr,
    @Default('') String medium,
  }) = _ItemContent;

  factory ItemContent.fromJson(Map<String, dynamic> json) =>
      _$ItemContentFromJson(json);
}
