import '../widgets/creation_reference_actions.dart';
import 'dart:async';

import '../../../shared/widgets/desktop_file_drop_target.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/app_brand.dart';
import '../../../core/database/app_database.dart';
import '../../../core/models/media_creation.dart';
import '../../../desktop/hotkeys/chat_action_bus.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../shared/widgets/sliding_segmented_tabs.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../shared/widgets/thinking_sheen.dart';
import '../../../theme/app_font_weights.dart';
import '../providers/media_creation_controller.dart';
import '../widgets/creation_composer.dart';
import '../widgets/creation_controls.dart';
import '../widgets/creation_gallery.dart';
import '../widgets/creation_display_menu.dart';
import '../widgets/creation_reference_picker.dart';
import '../widgets/creation_timeline.dart';
import '../widgets/creation_topic_card.dart';
import '../../model/widgets/mobile_model_title.dart';

class MediaCreationPage extends StatefulWidget {
  const MediaCreationPage({
    super.key,
    required this.onOpenDrawer,
    this.artworkRequest,
    this.onArtworkOpened,
  });

  final VoidCallback onOpenDrawer;
  final OpenCreationArtwork? artworkRequest;
  final VoidCallback? onArtworkOpened;

  @override
  MediaCreationPageState createState() => MediaCreationPageState();
}

class MediaCreationPageState extends State<MediaCreationPage> {
  final _galleryKey = GlobalKey<CreationGalleryState>();
  bool _searching = false;
  String _query = '';
  bool _gallery = false;

  bool handleBack() {
    if (!AppBrand.isVio) return false;
    if (_galleryKey.currentState?.dismissSelection() == true) return true;
    if (!_searching && !_gallery) return false;
    setState(() {
      if (_searching) {
        _searching = false;
      } else {
        _gallery = false;
      }
      _query = '';
    });
    return true;
  }

  @override
  void initState() {
    super.initState();
    _gallery = widget.artworkRequest != null;
  }

  @override
  void didUpdateWidget(covariant MediaCreationPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.artworkRequest != null &&
        widget.artworkRequest != oldWidget.artworkRequest) {
      _gallery = true;
      _searching = false;
      _query = '';
    }
  }

  void _openTopic(String id, {String? batch}) {
    unawaited(
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) =>
              _MobileTopicPage(topicId: id, highlightBatchId: batch),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = context.watch<MediaCreationController>();
    final l10n = AppLocalizations.of(context)!;
    final topics = media.searchTopics(_query).toList();
    final searchHint = _gallery
        ? l10n.creationSearchGallery
        : l10n.creationSearchTopics;
    final worksOnly = AppBrand.isVio && _gallery;
    void switchPage(bool works) => setState(() {
      _gallery = works;
      _searching = false;
      _query = '';
    });
    final gallery = CreationGallery(
      key: _galleryKey,
      desktop: false,
      mobileQuery: _query,
      artworkRequest: widget.artworkRequest,
      onArtworkOpened: widget.onArtworkOpened,
      onOpenTopic: (id, batch) => _openTopic(id, batch: batch),
    );
    final page = worksOnly
        ? gallery
        : CreationComposerStack(
            desktop: false,
            composer: CreationComposer(
              desktop: false,
              modelInHeader: AppBrand.isVio,
              onSent: _openTopic,
            ),
            content: _gallery
                ? gallery
                : _MobileTopics(
                    query: _query,
                    items: topics,
                    display: media.topicView,
                    onCycleView: () {
                      final modes = CreationTopicView.values;
                      unawaited(
                        media.setTopicView(
                          modes[(media.topicView.index + 1) % modes.length],
                        ),
                      );
                    },
                    onOpen: _openTopic,
                  ),
          );
    return CreationSurface(
      child: SafeArea(
        bottom: worksOnly,
        child: Column(
          children: [
            CreationMobileBar(
              searching: _searching,
              centerTitle: !AppBrand.isVio || worksOnly,
              trailingWidth: AppBrand.isVio && !worksOnly ? 88 : 44,
              leading: IosIconButton(
                icon: _searching || worksOnly ? Lucide.ArrowLeft : null,
                builder: _searching || worksOnly
                    ? null
                    : (color) => SvgPicture.asset(
                        'assets/icons/list.svg',
                        width: 14,
                        height: 14,
                        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                      ),
                visualSize: 44,
                minSize: 44,
                tooltip: _searching || worksOnly
                    ? MaterialLocalizations.of(context).backButtonTooltip
                    : MaterialLocalizations.of(context).showMenuTooltip,
                onTap: AppBrand.isVio && (_searching || worksOnly)
                    ? handleBack
                    : _searching
                    ? () => setState(() {
                        _searching = false;
                        _query = '';
                      })
                    : widget.onOpenDrawer,
              ),
              title: _searching
                  ? CreationSearchBox(
                      hint: searchHint,
                      mobile: true,
                      autofocus: true,
                      onChanged: (value) => setState(() => _query = value),
                    )
                  : AppBrand.isVio && !worksOnly
                  ? _CreationModelTitle(media: media)
                  : Text(
                      worksOnly ? l10n.creationWorksPage : l10n.creationTitle,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
              trailing: _searching
                  ? null
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (AppBrand.isVio && !worksOnly)
                          IosIconButton(
                            icon: LucideIcons.images400,
                            size: 20,
                            minSize: 44,
                            tooltip: l10n.creationWorksPage,
                            onTap: () => switchPage(true),
                          ),
                        IosIconButton(
                          icon: Lucide.Search,
                          size: 20,
                          minSize: 44,
                          tooltip: searchHint,
                          onTap: () => setState(() => _searching = true),
                        ),
                      ],
                    ),
            ),
            if (!AppBrand.isVio)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: SlidingSegmentedTabs(
                  index: _gallery ? 1 : 0,
                  height: 38,
                  tabs: [
                    SegmentedTab(label: l10n.creationTopics),
                    SegmentedTab(label: l10n.creationGallery),
                  ],
                  onChanged: (index) => switchPage(index == 1),
                ),
              ),
            Expanded(
              child: AppBrand.isVio
                  ? TweenAnimationBuilder<double>(
                      key: ValueKey(worksOnly),
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: handoffDuration(context, 180),
                      curve: Curves.easeOutCubic,
                      child: page,
                      builder: (_, value, child) => Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 6 * (1 - value)),
                          child: child,
                        ),
                      ),
                    )
                  : page,
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileTopics extends StatelessWidget {
  const _MobileTopics({
    required this.items,
    required this.query,
    required this.display,
    required this.onCycleView,
    required this.onOpen,
  });

  final String query;
  final List<GenerationTopicRow> items;
  final CreationTopicView display;
  final VoidCallback onCycleView;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final covers = display == CreationTopicView.covers;
    final list = display == CreationTopicView.list;
    final showFirst = display == CreationTopicView.coverAndTitle;
    Widget card(GenerationTopicRow topic, {bool wide = false}) =>
        CreationTopicCard(
          key: ValueKey(topic.id),
          topic: topic,
          wide: wide,
          onOpen: () => onOpen(topic.id),
        );
    return CustomScrollView(
      slivers: [
        if (!AppBrand.isVio || items.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.creationAllTopicCount(items.length),
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .42),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Builder(
                    builder: (anchor) => IosIconButton(
                      icon: creationTopicViewIcon(display),
                      size: 18,
                      minSize: 36,
                      tooltip: l10n.creationDisplayAndGames,
                      onTap: AppBrand.isVio
                          ? onCycleView
                          : () =>
                                showCreationDisplayMenu(anchor, desktop: false),
                      onLongPress: AppBrand.isVio
                          ? () =>
                                showCreationDisplayMenu(anchor, desktop: false)
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (items.isEmpty)
          SliverFillRemaining(
            child: query.trim().isEmpty
                ? AppBrand.isVio
                      ? const SizedBox.shrink()
                      : const CreationEmptyState()
                : Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(l10n.creationNoMatchingTopics),
                    ),
                  ),
          ),
        if (items.isNotEmpty) ...[
          if (showFirst)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              sliver: SliverToBoxAdapter(child: card(items.first, wide: true)),
            ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              covers ? 10 : 16,
              0,
              covers ? 10 : 16,
              CreationDockInset.bottomOf(context, 156),
            ),
            sliver: list
                ? SliverList.separated(
                    separatorBuilder: (_, _) => const SizedBox(height: 4),
                    itemCount: items.length,
                    itemBuilder: (_, i) => card(items[i]),
                  )
                : CreationTopicGrid(
                    desktop: false,
                    covers: covers,
                    itemCount: items.length - (showFirst ? 1 : 0),
                    itemBuilder: (_, i) => card(items[i + (showFirst ? 1 : 0)]),
                  ),
          ),
        ],
      ],
    );
  }
}

class _MobileTopicPage extends StatelessWidget {
  const _MobileTopicPage({required this.topicId, this.highlightBatchId});

  final String topicId;
  final String? highlightBatchId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<MediaCreationController>();
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final topic = state.topic(topicId);
    final name = topic?.title ?? '';
    final naming = state.namingTopic(topicId) || name.isEmpty;
    return CreationSurface(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              CreationMobileBar(
                centerTitle: !AppBrand.isVio,
                leading: IosIconButton(
                  icon: Lucide.ArrowLeft,
                  minSize: 44,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                title: AppBrand.isVio
                    ? _CreationModelTitle(media: state)
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ThinkingSheen(
                            enabled: naming,
                            child: Text(
                              naming ? l10n.creationNaming : name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: AppFontWeights.semibold,
                              ),
                            ),
                          ),
                          Text(
                            l10n.creationGenerationCount(
                              state.batchesFor(topicId).length,
                            ),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                trailing: topic == null
                    ? null
                    : IosIconButton(
                        icon: Lucide.Ellipsis,
                        minSize: 42,
                        tooltip: l10n.chatMessageWidgetMoreTooltip,
                        onTap: () => showCreationTopicMenu(
                          context,
                          topic,
                          desktop: false,
                          onDeleted: () => Navigator.of(context).pop(),
                        ),
                      ),
              ),
              Expanded(
                child: CreationComposerStack(
                  desktop: false,
                  topicId: topicId,
                  composer: CreationComposer(
                    topicId: topicId,
                    desktop: false,
                    modelInHeader: AppBrand.isVio,
                    onSent: (_) {},
                  ),
                  content: CreationTimeline(
                    topicId: topicId,
                    desktop: false,
                    highlightBatchId: highlightBatchId,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreationModelTitle extends StatelessWidget {
  const _CreationModelTitle({required this.media});

  final MediaCreationController media;

  @override
  Widget build(BuildContext context) {
    final model = media.model;
    return MobileModelTitle(
      model: model?.spec.displayName,
      onTap: media.models.isEmpty
          ? null
          : () => unawaited(showMobileCreationModelPicker(context, media)),
    );
  }
}

class CreationComposerStack extends StatefulWidget {
  const CreationComposerStack({
    super.key,
    required this.desktop,
    required this.content,
    required this.composer,
    this.topicId,
  });

  final bool desktop;
  final String? topicId;
  final Widget content, composer;

  @override
  State<CreationComposerStack> createState() => _CreationComposerStackState();
}

class _CreationComposerStackState extends State<CreationComposerStack> {
  bool _measurePending = false;
  final _dockKey = GlobalKey();
  double _dockHeight = 0;

  void _measureDock() {
    if (_measurePending) return;
    _measurePending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measurePending = false;
      if (!mounted) return;
      final size = _dockKey.currentContext?.size;
      if (size != null && size.height != _dockHeight) {
        setState(() => _dockHeight = size.height);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _measureDock();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final media = context.read<MediaCreationController>();
    final l10n = AppLocalizations.of(context)!;
    final surface = colors.surface;
    final desktop = widget.desktop;
    final stack = Stack(
      children: [
        Positioned.fill(
          child: CreationDockInset(height: _dockHeight, child: widget.content),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 120,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [surface.withValues(alpha: 0), surface],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: desktop ? 24 : 10,
          right: desktop ? 24 : 10,
          bottom: 0,
          child: NotificationListener<SizeChangedLayoutNotification>(
            onNotification: (_) {
              _measureDock();
              return false;
            },
            child: SizeChangedLayoutNotifier(
              key: _dockKey,
              child: SafeArea(
                top: false,
                minimum: const EdgeInsets.only(bottom: 12),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: widget.composer,
                ),
              ),
            ),
          ),
        ),
      ],
    );
    if (!desktop) return stack;
    return DesktopFileDropTarget(
      overlay: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colors.primary, width: 2),
          color: surface.withValues(alpha: .86),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.imagePlus, color: colors.primary, size: 30),
              const SizedBox(height: 10),
              Text(
                media.mode == MediaMode.video
                    ? l10n.creationFirstFrameDrop
                    : l10n.creationReferenceDrop,
              ),
            ],
          ),
        ),
      ),
      onFiles: (files) {
        final paths = creationImagePaths(files.map((file) => file.path));
        if (paths.isEmpty) return;
        addCreationReferences(context, media, widget.topicId, paths);
      },
      child: stack,
    );
  }
}
