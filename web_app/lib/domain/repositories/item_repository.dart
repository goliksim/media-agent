import '../entities/item_content.dart';
import '../entities/item_record.dart';

abstract class ItemRepository {
  Future<List<ItemRecord>> fetchItems({String? status});
  Future<ItemRecord> fetchItem(String id);
  Future<ItemRecord> generate(String id);
  Future<ItemRecord> approve(String id);
  Future<ItemRecord> updateContent(String id, ItemContent content);
  Future<Map<String, dynamic>> publish(String id);
  Future<ItemRecord> restoreVersion(String id, String versionId);
}
