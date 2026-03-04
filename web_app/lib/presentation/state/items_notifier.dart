import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/remote/api_client.dart';
import '../../data/repositories/item_repository_impl.dart';
import '../../domain/entities/item_record.dart';
import '../../domain/repositories/item_repository.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final itemRepositoryProvider = Provider<ItemRepository>((ref) {
  final apiClient = ref.read(apiClientProvider);
  return ItemRepositoryImpl(apiClient: apiClient);
});

final itemsProvider = AsyncNotifierProvider<ItemsNotifier, List<ItemRecord>>(
  ItemsNotifier.new,
);

class ItemsNotifier extends AsyncNotifier<List<ItemRecord>> {
  @override
  Future<List<ItemRecord>> build() async {
    return _load();
  }

  Future<List<ItemRecord>> _load({String? status}) async {
    final repo = ref.read(itemRepositoryProvider);
    return repo.fetchItems(status: status);
  }

  Future<void> refresh({String? status}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _load(status: status));
  }
}
