import 'package:diff_match_patch/diff_match_patch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:url_launcher/url_launcher.dart';

import '../../domain/entities/item_content.dart';
import '../../domain/entities/item_record.dart';
import '../../domain/entities/item_version.dart';
import '../state/item_detail_notifier.dart';
import '../theme/app_theme.dart';

class DetailScreen extends ConsumerStatefulWidget {
  const DetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends ConsumerState<DetailScreen> {
  final _threadsController = TextEditingController();
  final _linkedinController = TextEditingController();
  final _telegramController = TextEditingController();
  final _habrController = TextEditingController();
  final _mediumController = TextEditingController();
  final _overlayController = OverlayPortalController();
  _Platform _selectedPlatform = _Platform.threads;
  String? _syncedItemId;
  int _syncedVersionCount = 0;

  @override
  void dispose() {
    _threadsController.dispose();
    _linkedinController.dispose();
    _telegramController.dispose();
    _habrController.dispose();
    _mediumController.dispose();
    super.dispose();
  }

  void _syncControllers(ItemRecord item) {
    if (_syncedItemId == item.id &&
        _syncedVersionCount == item.versions.length) {
      return;
    }
    _syncedItemId = item.id;
    _syncedVersionCount = item.versions.length;
    _threadsController.text = item.content.threads;
    _linkedinController.text = item.content.linkedin;
    _telegramController.text = item.content.telegram;
    _habrController.text = item.content.habr;
    _mediumController.text = item.content.medium;
  }

  @override
  Widget build(BuildContext context) {
    final itemAsync = ref.watch(itemDetailProvider(widget.itemId));
    return _DetailScaffold(
      itemAsync: itemAsync,
      overlayController: _overlayController,
      onGenerate: () =>
          ref.read(itemDetailProvider(widget.itemId).notifier).generate(),
      onApprove: () =>
          ref.read(itemDetailProvider(widget.itemId).notifier).approve(),
      onPublish: () async {
        final response = await ref
            .read(itemDetailProvider(widget.itemId).notifier)
            .publish();
        _showPublishResult(response);
      },
      onSave: () {
        final content = ItemContent(
          threads: _threadsController.text,
          linkedin: _linkedinController.text,
          telegram: _telegramController.text,
          habr: _habrController.text,
          medium: _mediumController.text,
        );
        ref
            .read(itemDetailProvider(widget.itemId).notifier)
            .updateContent(content);
      },
      onRestoreVersion: (versionId) {
        ref
            .read(itemDetailProvider(widget.itemId).notifier)
            .restoreVersion(versionId);
      },
      onShowDiff: (version, current) {
        _showDiffDialog(context, version, current);
      },
      onItemLoaded: _syncControllers,
      editors: _Editors(
        threads: _threadsController,
        linkedin: _linkedinController,
        telegram: _telegramController,
        habr: _habrController,
        medium: _mediumController,
      ),
      selectedPlatform: _selectedPlatform,
      onPlatformChanged: (platform) {
        setState(() => _selectedPlatform = platform);
      },
    );
  }

  void _showPublishResult(Map<String, dynamic> response) {
    _overlayController.show();
    Future<void>.delayed(const Duration(seconds: 4), () {
      if (_overlayController.isShowing) {
        _overlayController.hide();
      }
    });
  }
}

class _DetailScaffold extends StatelessWidget {
  const _DetailScaffold({
    required this.itemAsync,
    required this.overlayController,
    required this.onGenerate,
    required this.onApprove,
    required this.onPublish,
    required this.onSave,
    required this.onRestoreVersion,
    required this.onShowDiff,
    required this.onItemLoaded,
    required this.editors,
    required this.selectedPlatform,
    required this.onPlatformChanged,
  });

  final AsyncValue<ItemRecord> itemAsync;
  final OverlayPortalController overlayController;
  final VoidCallback onGenerate;
  final VoidCallback onApprove;
  final Future<void> Function() onPublish;
  final VoidCallback onSave;
  final ValueChanged<String> onRestoreVersion;
  final void Function(ItemVersion, ItemContent) onShowDiff;
  final ValueChanged<ItemRecord> onItemLoaded;
  final _Editors editors;
  final _Platform selectedPlatform;
  final ValueChanged<_Platform> onPlatformChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали')),
      body: OverlayPortal(
        controller: overlayController,
        overlayChildBuilder: (context) => _PublishOverlay(
          onClose: overlayController.hide,
        ),
        child: itemAsync.when(
          data: (item) => _DetailBody(
            item: item,
            onGenerate: onGenerate,
            onApprove: onApprove,
            onPublish: onPublish,
            onSave: onSave,
            onRestoreVersion: onRestoreVersion,
            onShowDiff: onShowDiff,
            onItemLoaded: onItemLoaded,
            editors: editors,
            selectedPlatform: selectedPlatform,
            onPlatformChanged: onPlatformChanged,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('Ошибка: $error')),
        ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({
    required this.item,
    required this.onGenerate,
    required this.onApprove,
    required this.onPublish,
    required this.onSave,
    required this.onRestoreVersion,
    required this.onShowDiff,
    required this.onItemLoaded,
    required this.editors,
    required this.selectedPlatform,
    required this.onPlatformChanged,
  });

  final ItemRecord item;
  final VoidCallback onGenerate;
  final VoidCallback onApprove;
  final Future<void> Function() onPublish;
  final VoidCallback onSave;
  final ValueChanged<String> onRestoreVersion;
  final void Function(ItemVersion, ItemContent) onShowDiff;
  final ValueChanged<ItemRecord> onItemLoaded;
  final _Editors editors;
  final _Platform selectedPlatform;
  final ValueChanged<_Platform> onPlatformChanged;

  @override
  Widget build(BuildContext context) {
    onItemLoaded(item);
    final colors = Theme.of(context).extension<BrandColors>();
 
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 1100;
        if (isWide) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeaderAndActions(
                  item: item,
                  isWide: true, 
                  accent: colors?.accent,
                  success: colors?.success,
                  warning: colors?.warning,
                  onGenerate: onGenerate,
                  onApprove: onApprove,
                  onPublish: onPublish,
                  onSave: onSave,
                ),
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _EditorsGrid(
                        editors: editors,
                        isWide: true,
                        selected: selectedPlatform,
                        onChanged: onPlatformChanged,
                      ),
                    ),
                    const SizedBox(width: 24),
                    SizedBox(
                      width: 320,
                      child: _VersionsList(
                        versions: item.versions,
                        current: item.content,
                        onRestore: onRestoreVersion,
                        onDiff: onShowDiff,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderAndActions(
                item: item,
                isWide: false, 
                accent: colors?.accent,
                success: colors?.success,
                warning: colors?.warning,
                onGenerate: onGenerate,
                onApprove: onApprove,
                onPublish: onPublish,
                onSave: onSave,
              ),
              const SizedBox(height: 24),
              _EditorsGrid(
                editors: editors,
                isWide: false,
                selected: selectedPlatform,
                onChanged: onPlatformChanged,
              ),
              const SizedBox(height: 24),
              _VersionsList(
                versions: item.versions,
                current: item.content,
                onRestore: onRestoreVersion,
                onDiff: onShowDiff,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeaderAndActions extends StatelessWidget {
  const _HeaderAndActions({
    required this.item,
    required this.isWide, 
    required this.accent,
    required this.success,
    required this.warning,
    required this.onGenerate,
    required this.onApprove,
    required this.onPublish,
    required this.onSave,
  });

  final ItemRecord item;
  final bool isWide; 
  final Color? accent;
  final Color? success;
  final Color? warning;
  final VoidCallback onGenerate;
  final VoidCallback onApprove;
  final Future<void> Function() onPublish;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    if (!isWide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(item: item ),
          const SizedBox(height: 16),
          _ActionBar(
            accent: accent,
            success: success,
            warning: warning,
            onGenerate: onGenerate,
            onApprove: onApprove,
            onPublish: onPublish,
            onSave: onSave,
            isWide: isWide,
          ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _Header(item: item)),
        const SizedBox(width: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child:   Center(
              child: _ActionBar(
                accent: accent,
                success: success,
                warning: warning,
                onGenerate: onGenerate,
                onApprove: onApprove,
                onPublish: onPublish,
                onSave: onSave,
                isWide: isWide,
              ),
            ),
          
        ),
      ],
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({
    required this.accent,
    required this.success,
    required this.warning,
    required this.onGenerate,
    required this.onApprove,
    required this.onPublish,
    required this.onSave,
    required this.isWide,
  });

  final Color? accent;
  final Color? success;
  final Color? warning;
  final VoidCallback onGenerate;
  final VoidCallback onApprove;
  final Future<void> Function() onPublish;
  final VoidCallback onSave;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final items = [
      _ActionButton(label: 'Generate', color: accent, onPressed: onGenerate),
      _ActionButton(label: 'Approve', color: success, onPressed: onApprove),
      _ActionButton(
        label: 'Publish',
        color: warning,
        onPressed: () => onPublish(),
      ),
      _ActionButton(label: 'Save', onPressed: onSave),
    ];
     
    return GridView.count(
      scrollDirection: isWide? Axis.vertical: Axis.vertical,
      shrinkWrap: true,
      crossAxisCount: isWide? 1: items.length,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 3.2,
      physics: const NeverScrollableScrollPhysics(),
      children: items,
    );
  }
}

class _EditorsGrid extends StatelessWidget {
  const _EditorsGrid({
    required this.editors,
    required this.isWide,
    required this.selected,
    required this.onChanged,
  });

  final _Editors editors;
  final bool isWide;
  final _Platform selected;
  final ValueChanged<_Platform> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PlatformSelector(
          selected: selected,
          onChanged: onChanged,
          isWide: isWide,
        ),
        const SizedBox(height: 16),
        _editorForPlatform(selected, editors),
      ],
    );
  }
}

class _PlatformSelector extends StatelessWidget {
  const _PlatformSelector({
    required this.selected,
    required this.onChanged,
    required this.isWide,
  });

  final _Platform selected;
  final ValueChanged<_Platform> onChanged;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final children = _Platform.values
        .map(
          (platform) => ChoiceChip(
            label: Text(_platformLabel(platform)),
            selected: selected == platform,
            onSelected: (_) => onChanged(platform),
          ),
        )
        .toList();
    if (isWide) {
      return Wrap(spacing: 8, runSpacing: 8, children: children);
    }
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          const SizedBox(width: 8),
          ...children.map((chip) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: chip,
              )),
        ],
      ),
    );
  }
}

Widget _editorForPlatform(_Platform platform, _Editors editors) {
  switch (platform) {
    case _Platform.threads:
      return _EditorPanel(title: 'Threads', controller: editors.threads);
    case _Platform.linkedin:
      return _EditorPanel(title: 'LinkedIn', controller: editors.linkedin);
    case _Platform.telegram:
      return _EditorPanel(title: 'Telegram', controller: editors.telegram);
    case _Platform.habr:
      return _EditorPanel(title: 'Habr', controller: editors.habr);
    case _Platform.medium:
      return _EditorPanel(title: 'Medium', controller: editors.medium);
  }
}

class _Editors {
  const _Editors({
    required this.threads,
    required this.linkedin,
    required this.telegram,
    required this.habr,
    required this.medium,
  });

  final TextEditingController threads;
  final TextEditingController linkedin;
  final TextEditingController telegram;
  final TextEditingController habr;
  final TextEditingController medium;
}

enum _Platform {
  threads,
  linkedin,
  telegram,
  habr,
  medium,
}

String _platformLabel(_Platform platform) {
  switch (platform) {
    case _Platform.threads:
      return 'Threads';
    case _Platform.linkedin:
      return 'LinkedIn';
    case _Platform.telegram:
      return 'Telegram';
    case _Platform.habr:
      return 'Habr';
    case _Platform.medium:
      return 'Medium';
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.item,});

  final ItemRecord item; 

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BrandColors>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        _MarkdownSection(
          markdown: item.body,
          maxHeight: _notePanelHeight(context),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            Chip(label: Text(item.status)),
            if (item.publishDate != null)
              Chip(label: Text('Дата: ${item.publishDate}')),
            if (item.notionUrl.isNotEmpty)
              OutlinedButton.icon(
                onPressed: () => _openNotion(item.notionUrl),
                icon: const Icon(Icons.open_in_new, size: 18),
                label: const Text('Открыть в Notion'),
                style: OutlinedButton.styleFrom(
                  backgroundColor: colors?.surfaceAlt,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _openNotion(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      return;
    }

    await launchUrl(uri, mode: LaunchMode.externalNonBrowserApplication);
  }
}

class _EditorPanel extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final int minLines;

  const _EditorPanel({
    required this.title,
    required this.controller,
    int? minLines,
  }) : minLines = minLines ?? 6;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            minLines: minLines,
            maxLines: minLines + 6,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MarkdownSection extends StatefulWidget {
  const _MarkdownSection({
    required this.markdown,
    required this.maxHeight,
  });

  final String markdown;
  final double maxHeight;

  @override
  State<_MarkdownSection> createState() => _MarkdownSectionState();
}

class _MarkdownSectionState extends State<_MarkdownSection> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.markdown.trim().isEmpty) {
      return const Text('Нет содержимого.');
    }
    return Container(
      constraints: BoxConstraints(maxHeight: widget.maxHeight),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Scrollbar(
          thumbVisibility: true,
          controller: _scrollController,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: _MarkdownOrHtml(markdown: widget.markdown),
          ),
        ),
      ),
    );
  }
}

double _notePanelHeight(BuildContext context) {
  return (MediaQuery.of(context).size.height * 0.45).clamp(220.0, 620.0);
}

class _MarkdownOrHtml extends StatelessWidget {
  const _MarkdownOrHtml({required this.markdown});

  final String markdown;

  @override
  Widget build(BuildContext context) {
    final html = md.markdownToHtml(
      markdown,
      extensionSet: md.ExtensionSet.gitHubWeb,
    );

    return Html(data: html);
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    this.color,
    required this.onPressed,
  });

  final String label;
  final Color? color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          textStyle: Theme.of(context).textTheme.titleSmall,
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}

class _VersionsList extends StatelessWidget {
  const _VersionsList({
    required this.versions,
    required this.current,
    required this.onRestore,
    required this.onDiff,
  });

  final List<ItemVersion> versions;
  final ItemContent current;
  final ValueChanged<String> onRestore;
  final void Function(ItemVersion, ItemContent) onDiff;

  @override
  Widget build(BuildContext context) {
    if (versions.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('История версий', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        ...versions.map(
          (version) => Card(
            child: ListTile(
              title: Text('Version ${version.id.substring(0, 6)}'),
              subtitle: Text('${version.source} · ${version.createdAt}'),
              trailing: Wrap(
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: () => onDiff(version, current),
                    child: const Text('Diff'),
                  ),
                  FilledButton(
                    onPressed: () => onRestore(version.id),
                    child: const Text('Restore'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

void _showDiffDialog(
  BuildContext context,
  ItemVersion version,
  ItemContent current,
) {
  const tabs = [
    Tab(text: 'Threads'),
    Tab(text: 'LinkedIn'),
    Tab(text: 'Telegram'),
    Tab(text: 'Habr'),
    Tab(text: 'Medium'),
  ];
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Diff vs current (${version.id.substring(0, 6)})'),
        content: SizedBox(
          width: 800,
          height: 520,
          child: DefaultTabController(
            length: tabs.length,
            child: Column(
              children: [
                const TabBar(tabs: tabs),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    children: [
                      _DiffView(
                        oldText: version.content.threads,
                        newText: current.threads,
                      ),
                      _DiffView(
                        oldText: version.content.linkedin,
                        newText: current.linkedin,
                      ),
                      _DiffView(
                        oldText: version.content.telegram,
                        newText: current.telegram,
                      ),
                      _DiffView(
                        oldText: version.content.habr,
                        newText: current.habr,
                      ),
                      _DiffView(
                        oldText: version.content.medium,
                        newText: current.medium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}

class _DiffView extends StatelessWidget {
  const _DiffView({required this.oldText, required this.newText});

  final String oldText;
  final String newText;

  @override
  Widget build(BuildContext context) {
    final html = _diffHtml(oldText, newText);
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: SingleChildScrollView(
        child: Html(
          data: html,
          style: {
            'ins': Style(
              backgroundColor: const Color(0xFFB7F4C8),
              textDecoration: TextDecoration.none,
              display: Display.inline,
            ),
            'del': Style(
              backgroundColor: const Color(0xFFF8B4B4),
              textDecoration: TextDecoration.lineThrough,
              display: Display.inline,
            ),
            'span': Style(display: Display.inline),
          },
        ),
      ),
    );
  }
}

String _diffHtml(String oldText, String newText) {
  final dmp = DiffMatchPatch();
  final diffs = dmp.diff(oldText, newText);
  dmp.diffCleanupSemantic(diffs);
  return _diffsToHtml(diffs);
}

String _diffsToHtml(List<Diff> diffs) {
  final buffer = StringBuffer();
  for (final diff in diffs) {
    final text = _escapeHtml(diff.text).replaceAll('\n', '<br>');
    switch (diff.operation) {
      case DIFF_INSERT:
        buffer.write(
          '<ins style="background:#d4fcbc;text-decoration:none;">$text</ins>',
        );
        break;
      case DIFF_DELETE:
        buffer.write(
          '<del style="background:#fbb6c2;">$text</del>',
        );
        break;
      case DIFF_EQUAL:
        buffer.write('<span>$text</span>');
        break;
    }
  }
  return buffer.toString();
}

String _escapeHtml(String input) {
  return input
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');
}

class _PublishOverlay extends StatelessWidget {
  const _PublishOverlay({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 24,
      top: 24,
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle),
              const SizedBox(width: 12),
              const Text('Publish выполнен'),
              IconButton(
                onPressed: onClose,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
