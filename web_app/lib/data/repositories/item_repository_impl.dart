import '../../domain/entities/item_content.dart';
import '../../domain/entities/item_record.dart';
import '../../domain/repositories/item_repository.dart';
import '../remote/api_client.dart';

class ItemRepositoryImpl implements ItemRepository {
  ItemRepositoryImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<ItemRecord>> fetchItems({String? status}) async {
    final data = await _apiClient.fetchItems(status: status);
    return data
        .map((entry) => ItemRecord.fromJson(entry as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ItemRecord> fetchItem(String id) async {
    final data = await _apiClient.fetchItem(id);
    return ItemRecord.fromJson(data);
  }

  @override
  Future<ItemRecord> generate(String id) async {
    final data = await _apiClient.generate(id);
    return ItemRecord.fromJson(data);
  }

  @override
  Future<ItemRecord> approve(String id) async {
    final data = await _apiClient.approve(id);
    return ItemRecord.fromJson(data);
  }

  @override
  Future<ItemRecord> updateContent(String id, ItemContent content) async {
    final data = await _apiClient.updateContent(id, content.toJson());
    return ItemRecord.fromJson(data);
  }

  @override
  Future<Map<String, dynamic>> publish(String id) async {
    return _apiClient.publish(id);
  }

  @override
  Future<ItemRecord> restoreVersion(String id, String versionId) async {
    final data = await _apiClient.restoreVersion(id, versionId);
    return ItemRecord.fromJson(data);
  }
}
