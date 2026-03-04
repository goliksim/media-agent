import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/item_record.dart';
import '../state/items_notifier.dart';
import '../theme/app_theme.dart';
import 'detail_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String? _statusFilter;

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(itemsProvider);

    return _HomeScaffold(
      statusFilter: _statusFilter,
      itemsAsync: itemsAsync,
      onStatusChange: (value) {
        setState(() => _statusFilter = value);
        ref.read(itemsProvider.notifier).refresh(status: value);
      },
      onRefresh: () =>
          ref.read(itemsProvider.notifier).refresh(status: _statusFilter),
    );
  }
}

class _HomeScaffold extends StatelessWidget {
  const _HomeScaffold({
    required this.statusFilter,
    required this.itemsAsync,
    required this.onStatusChange,
    required this.onRefresh,
  });

  final String? statusFilter;
  final AsyncValue<List<ItemRecord>> itemsAsync;
  final ValueChanged<String?> onStatusChange;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Media Agent'),
        actions: [
          IconButton(onPressed: onRefresh, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: _HomeBody(
        statusFilter: statusFilter,
        itemsAsync: itemsAsync,
        onStatusChange: onStatusChange,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onRefresh,
        label: const Text('Обновить'),
        icon: const Icon(Icons.sync),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({
    required this.statusFilter,
    required this.itemsAsync,
    required this.onStatusChange,
  });

  final String? statusFilter;
  final AsyncValue<List<ItemRecord>> itemsAsync;
  final ValueChanged<String?> onStatusChange;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BrandColors>();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.surface,
            colors?.surfaceAlt ?? Theme.of(context).colorScheme.surface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          _FilterBar(status: statusFilter, onChanged: onStatusChange),
          Expanded(
            child: itemsAsync.when(
              data: (items) => _ItemList(items: items),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Text('Ошибка загрузки: $error'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.status,
    required this.onChanged,
  });

  final String? status;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Text('Статус:'),
          const SizedBox(width: 12),
          DropdownButton<String?>(
            value: status,
            onChanged: onChanged,
            items: const [
              DropdownMenuItem(value: null, child: Text('Все')),
              DropdownMenuItem(value: 'Draft', child: Text('Draft')),
              DropdownMenuItem(
                  value: 'AI Generated', child: Text('AI Generated')),
              DropdownMenuItem(value: 'Approved', child: Text('Approved')),
              DropdownMenuItem(
                  value: 'Needs Manual Publish', child: Text('Manual')),
              DropdownMenuItem(value: 'Published', child: Text('Published')),
            ],
          ),
        ],
      ),
    );
  }
}

class _ItemList extends StatelessWidget {
  const _ItemList({required this.items});

  final List<ItemRecord> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 900;
        final crossAxisCount = isWide ? 2 : 1;
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: isWide ? 3.2 : 2.8,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) => _ItemCard(item: items[index]),
        );
      },
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.item});

  final ItemRecord item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BrandColors>();
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => DetailScreen(itemId: item.id),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: colors?.accent.withValues(alpha: 0.2) ?? Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 12),
                _StatusChip(status: item.status),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              item.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Wrap(
              spacing: 8,
              children: item.tags.map((tag) => Chip(label: Text(tag))).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BrandColors>();
    final color = switch (status) {
      'Published' => colors?.success ?? Colors.green,
      'Approved' => colors?.accent ?? Colors.blue,
      'Needs Manual Publish' => colors?.warning ?? Colors.orange,
      'AI Generated' =>
        colors?.accent.withValues(alpha: 0.7) ?? Colors.blueGrey,
      _ => Colors.grey,
    };
    return Chip(
      label: Text(status),
      backgroundColor: color.withValues(alpha: 0.15),
      labelStyle: TextStyle(color: color),
    );
  }
}
