import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/item_content.dart';
import '../../domain/entities/item_record.dart';
import 'items_notifier.dart';

final itemDetailProvider =
    AsyncNotifierProviderFamily<ItemDetailNotifier, ItemRecord, String>(
  ItemDetailNotifier.new,
);

class ItemDetailNotifier extends FamilyAsyncNotifier<ItemRecord, String> {
  @override
  Future<ItemRecord> build(String id) async {
    return _fetch(id);
  }

  Future<ItemRecord> _fetch(String id) async {
    final repo = ref.read(itemRepositoryProvider);
    return repo.fetchItem(id);
  }

  Future<void> generate() async {
    final repo = ref.read(itemRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.generate(arg));
    ref.read(itemsProvider.notifier).refresh();
  }

  Future<void> approve() async {
    final repo = ref.read(itemRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.approve(arg));
    ref.read(itemsProvider.notifier).refresh();
  }

  Future<void> updateContent(ItemContent content) async {
    final repo = ref.read(itemRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.updateContent(arg, content));
    ref.read(itemsProvider.notifier).refresh();
  }

  Future<Map<String, dynamic>> publish() async {
    final repo = ref.read(itemRepositoryProvider);
    final response = await repo.publish(arg);
    state = await AsyncValue.guard(() => repo.fetchItem(arg));
    ref.read(itemsProvider.notifier).refresh();
    return response;
  }

  Future<void> restoreVersion(String versionId) async {
    final repo = ref.read(itemRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.restoreVersion(arg, versionId));
    ref.read(itemsProvider.notifier).refresh();
  }
}
