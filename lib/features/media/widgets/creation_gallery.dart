import 'creation_reference_actions.dart';
import 'dart:async';
import 'package:flutter/services.dart';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/app_brand.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/message_search_index.dart';
import '../../../core/models/media_creation.dart';
import '../../../core/services/chat/chat_service.dart';
import '../../../desktop/hotkeys/chat_action_bus.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../shared/widgets/snackbar.dart';
import '../../../shared/widgets/sliding_segmented_tabs.dart';
import '../../../theme/app_font_weights.dart';
import '../providers/media_creation_controller.dart';
import 'creation_lightbox.dart';
import 'creation_controls.dart';
import '../../../theme/app_semantic_colors.dart';

class CreationGallery extends StatefulWidget {
  const CreationGallery({
    super.key,
    required this.desktop,
    required this.onOpenTopic,
    this.onToggleRail,
    this.mobileQuery = '',
    this.artworkRequest,
    this.onArtworkOpened,
  });

  final bool desktop;
  final String mobileQuery;
  final OpenCreationTopic onOpenTopic;
  final VoidCallback? onToggleRail;
  final OpenCreationArtwork? artworkRequest;
  final VoidCallback? onArtworkOpened;

  @override
  CreationGalleryState createState() => CreationGalleryState();
}

class CreationGalleryState extends State<CreationGallery> {
  CreationGalleryFilter _filter = CreationGalleryFilter.all;
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  final _touchPositions = <int, Offset>{};
  double? _pinchStartSpan;
  int _pinchStartColumns = 3;
  int _mobileColumns = 3;
  bool _showArticles = false;
  final _gridKey = GlobalKey();
  final _gridScroll = ScrollController();
  final _selected = <String>{};
  bool _selecting = false;
  bool _deleting = false;
  ({int pointer, Offset start})? _selectionSwipe;
  int? _rectangleAnchor;
  bool _rectangleAdds = true;
  Set<String> _beforeRectangle = const {};
  String? _reorderId;
  int? _reorderPointer;
  String? _reorderTarget;
  Offset? _reorderAnchor;
  Offset? _dragPosition;
  bool _suppressPreview = false;
  Timer? _edgeScroll;
  OpenCreationArtwork? _opened;

  bool dismissSelection() {
    if (!_selecting) return false;
    if (!_deleting) _setSelecting(false);
    return true;
  }

  @override
  void didUpdateWidget(covariant CreationGallery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.artworkRequest != null &&
        widget.artworkRequest != oldWidget.artworkRequest) {
      _filter = CreationGalleryFilter.all;
      _showArticles = false;
      _search.clear();
    }
  }

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    _gridScroll.dispose();
    _edgeScroll?.cancel();
    super.dispose();
  }

  void _setSelecting(bool value) {
    if (_selecting == value) return;
    setState(() {
      _selecting = value;
      if (!value) {
        _selected.clear();
        _selectionSwipe = null;
      }
    });
  }

  Widget _buildSelectAllButton(
    AppLocalizations labels,
    List<GenerationItemRow> items,
    int selectedCount,
  ) {
    final all = selectedCount == items.length;
    return IosIconButton(
      icon: LucideIcons.listChecks400,
      minSize: 44,
      tooltip: all
          ? labels.sideDrawerSelectionDeselectAll
          : labels.sideDrawerSelectionSelectAll,
      onTap: _deleting || items.isEmpty
          ? null
          : () => setState(() {
              if (all) {
                _selected.clear();
              } else {
                _selected.addAll(items.map((item) => item.id));
              }
            }),
    );
  }

  Widget _buildSelectionActions(
    AppLocalizations labels,
    MediaCreationController media,
    List<GenerationItemRow> selected,
  ) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          IosIconButton(
            icon: LucideIcons.share2400,
            minSize: 44,
            tooltip: labels.creationShare,
            onTap: _deleting || selected.isEmpty
                ? null
                : () => shareCreationArtworks(context, selected),
          ),
          Expanded(
            child: Text(
              labels.sideDrawerSelectionTitle(selected.length),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IosIconButton(
            icon: LucideIcons.trash2400,
            minSize: 44,
            tooltip: labels.chatHistoryPageDelete,
            onTap: _deleting || selected.isEmpty
                ? null
                : () => _deleteSelection(media, selected),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteSelection(
    MediaCreationController media,
    List<GenerationItemRow> items,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.sideDrawerSelectionTitle(items.length)),
        content: Text(l10n.creationDeleteSelectionBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l10n.chatHistoryPageDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _deleting = true);
    var failed = false;
    for (final item in items) {
      try {
        await media.deleteItem(item);
        _selected.remove(item.id);
      } catch (_) {
        failed = true;
      }
    }
    if (!mounted) return;
    setState(() => _deleting = false);
    if (_selected.isEmpty) _setSelecting(false);
    if (failed) {
      showAppSnackBar(
        context,
        message: l10n.creationActionFailed,
        type: NotificationType.error,
      );
    }
  }

  int? _gridIndex(Offset position, int itemCount) {
    final box = _gridKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !_gridScroll.hasClients || itemCount == 0) {
      return null;
    }
    final point = box.globalToLocal(position);
    final stride = (box.size.width - 14) / _mobileColumns;
    if (stride <= 0) return null;
    final fromLeft = Directionality.of(context) == TextDirection.ltr
        ? point.dx
        : box.size.width - point.dx;
    final row = ((point.dy + _gridScroll.offset) / stride).floor();
    final column = ((fromLeft - 10) / stride).floor().clamp(
      0,
      _mobileColumns - 1,
    );
    return (row * _mobileColumns + column).clamp(0, itemCount - 1);
  }

  void _updateRectangle(List<GenerationItemRow> items, Offset position) {
    final start = _rectangleAnchor;
    final end = _gridIndex(position, items.length);
    if (start == null || end == null) return;
    _dragPosition = position;
    final firstRow = math.min(start ~/ _mobileColumns, end ~/ _mobileColumns);
    final lastRow = math.max(start ~/ _mobileColumns, end ~/ _mobileColumns);
    final firstColumn = math.min(start % _mobileColumns, end % _mobileColumns);
    final lastColumn = math.max(start % _mobileColumns, end % _mobileColumns);
    setState(() {
      _selected
        ..clear()
        ..addAll(_beforeRectangle);
      for (var row = firstRow; row <= lastRow; row++) {
        for (var column = firstColumn; column <= lastColumn; column++) {
          final index = row * _mobileColumns + column;
          if (index >= items.length) continue;
          final id = items[index].id;
          if (_rectangleAdds) {
            _selected.add(id);
          } else {
            _selected.remove(id);
          }
        }
      }
    });
  }

  void _startRectangle(
    int index,
    List<GenerationItemRow> items,
    Offset position,
  ) {
    if (_deleting || _reorderId != null || _touchPositions.length > 1) return;
    _selectionSwipe = null;
    _beforeRectangle = Set.of(_selected);
    _rectangleAdds = !_selected.contains(items[index].id);
    _rectangleAnchor = index;
    _setSelecting(true);
    _updateRectangle(items, position);
  }

  void _scrollAtDragEdge(List<GenerationItemRow> items) {
    if (_edgeScroll != null) return;
    _edgeScroll = Timer.periodic(const Duration(milliseconds: 24), (_) {
      final box = _gridKey.currentContext?.findRenderObject();
      final position = _dragPosition;
      if (box is! RenderBox || position == null || !_gridScroll.hasClients) {
        return;
      }
      final y = box.globalToLocal(position).dy;
      final step = y < 48
          ? -12
          : y > box.size.height - 48
          ? 12
          : 0;
      if (step == 0) return;
      final offset = (_gridScroll.offset + step).clamp(
        0.0,
        _gridScroll.position.maxScrollExtent,
      );
      if (offset == _gridScroll.offset) return;
      _gridScroll.jumpTo(offset);
      if (_rectangleAnchor != null) {
        _updateRectangle(items, position);
      } else if (_reorderId != null) {
        _updateReorder(items, position);
      }
    });
  }

  void _finishGesture() {
    _edgeScroll?.cancel();
    _edgeScroll = null;
    setState(() {
      _rectangleAnchor = null;
      _dragPosition = null;
      _reorderId = null;
      _reorderPointer = null;
      _reorderTarget = null;
      _reorderAnchor = null;
    });
  }

  void _updateReorder(List<GenerationItemRow> items, Offset position) {
    final index = _gridIndex(position, items.length);
    setState(() {
      _dragPosition = position;
      _reorderTarget = index == null ? null : items[index].id;
    });
  }

  void _gridPointer(
    PointerEvent event,
    MediaCreationController media,
    List<GenerationItemRow> items,
  ) {
    _updatePinch(event);
    if (_selecting && !_deleting) _trackSelectionSwipe(event);
    final source = _reorderId;
    if (source == null) return;
    if (_touchPositions.length > 1 || event is PointerCancelEvent) {
      _finishGesture();
      return;
    }
    if (event is PointerDownEvent) {
      _reorderPointer = event.pointer;
      _reorderAnchor = event.position;
    } else if (event is PointerMoveEvent && event.pointer == _reorderPointer) {
      _updateReorder(items, event.position);
      _scrollAtDragEdge(items);
    } else if (event is PointerUpEvent && event.pointer == _reorderPointer) {
      final target = _reorderTarget;
      final anchor = _reorderAnchor;
      if (anchor != null && (event.position - anchor).distance < 8) {
        _reorderPointer = null;
        return;
      }
      _suppressPreview = true;
      _finishGesture();
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _suppressPreview = false,
      );
      if (target != null && target != source) {
        unawaited(
          media.reorderGalleryItem(source, target).catchError((Object error) {
            if (mounted) {
              showAppSnackBar(
                context,
                message: AppLocalizations.of(context)!.creationActionFailed,
                type: NotificationType.error,
              );
            }
          }),
        );
      }
    }
  }

  void _trackSelectionSwipe(PointerEvent event) {
    if (event is PointerDownEvent) {
      _selectionSwipe = _touchPositions.length == 1 && _rectangleAnchor == null
          ? (pointer: event.pointer, start: event.position)
          : null;
      return;
    }
    final swipe = _selectionSwipe;
    if (swipe == null || event.pointer != swipe.pointer) return;
    final delta = event.position - swipe.start;
    if (event is PointerCancelEvent ||
        (event is PointerMoveEvent &&
            delta.dy.abs() > 22 &&
            delta.dy.abs() > delta.dx.abs())) {
      _selectionSwipe = null;
    } else if (event is PointerUpEvent) {
      _selectionSwipe = null;
      if (delta.dx < -64 && delta.dy.abs() < -delta.dx / 2) {
        _setSelecting(false);
      }
    }
  }

  void _updatePinch(PointerEvent event) {
    final wasPinching = _touchPositions.length >= 2;
    if (event is PointerUpEvent || event is PointerCancelEvent) {
      _touchPositions.remove(event.pointer);
      if (_touchPositions.length < 2) _pinchStartSpan = null;
      if (wasPinching && _touchPositions.length < 2) setState(() {});
      return;
    }
    if (event is PointerMoveEvent &&
        !_touchPositions.containsKey(event.pointer)) {
      return;
    }
    _touchPositions[event.pointer] = event.position;
    if (_rectangleAnchor != null) return;
    if (!wasPinching && _touchPositions.length == 2) setState(() {});
    if (_touchPositions.length > 2) _pinchStartSpan = null;
    if (_touchPositions.length != 2) return;
    final span =
        (_touchPositions.values.first - _touchPositions.values.last).distance;
    if (span < 8) return;
    if (_pinchStartSpan == null) {
      _pinchStartSpan = span;
      _pinchStartColumns = _mobileColumns;
      return;
    }
    final steps = (math.log(span / _pinchStartSpan!) / math.log(1.28)).round();
    final columns = (_pinchStartColumns - steps).clamp(1, 6);
    if (columns != _mobileColumns) setState(() => _mobileColumns = columns);
  }

  @override
  Widget build(BuildContext context) {
    final galleryContext = context;
    final media = context.watch<MediaCreationController>();
    final l10n = AppLocalizations.of(context)!;
    final query = widget.desktop ? _search.text : widget.mobileQuery;
    final chat = context.read<ChatService?>();
    String? conversationTitle(String id) => chat?.getConversation(id)?.title;
    final items = media.galleryItems(
      _filter,
      query,
      conversationTitle: conversationTitle,
    );
    if (widget.artworkRequest case final request? when request != _opened) {
      final item = media.item(request.itemId);
      if (item != null) {
        _opened = request;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || widget.artworkRequest != request) return;
          widget.onArtworkOpened?.call();
          showCreationLightbox(
            galleryContext,
            item,
            desktop: widget.desktop,
            gallery: items,
            onOpenTopic: widget.onOpenTopic,
          );
        });
      }
    }
    final colors = Theme.of(context).colorScheme;
    final mobileRecords = AppBrand.isVio && !widget.desktop;
    final selectedItems = items
        .where((item) => _selected.contains(item.id))
        .toList();
    final labels = [
      l10n.creationFilterAll,
      l10n.creationFilterImages,
      l10n.creationFilterVideos,
      l10n.creationFilterFavorites,
    ];
    void setFilter(int index) => setState(() {
      _showArticles = false;
      _filter = CreationGalleryFilter.values[index];
    });
    final tabs = SlidingSegmentedTabs(
      height: 28,
      compact: true,
      index: _filter.index,
      tabs: [for (final label in labels) SegmentedTab(label: label)],
      onChanged: setFilter,
    );
    final search = CreationSearchBox(
      controller: _search,
      focusNode: _searchFocus,
      hint: l10n.creationSearchGallery,
      onChanged: (_) => setState(() {}),
    );
    Widget mobileFilter(
      CreationGalleryFilter? filter,
      IconData icon,
      String label,
    ) {
      final selected = filter == null
          ? _showArticles
          : !_showArticles && _filter == filter;
      return Semantics(
        selected: selected,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: selected ? colors.secondaryContainer : Colors.transparent,
          ),
          child: IosIconButton(
            icon: icon,
            minSize: 44,
            size: 20,
            tooltip: label,
            onTap: _deleting
                ? null
                : () {
                    _finishGesture();
                    _setSelecting(false);
                    setState(() {
                      _filter = selected
                          ? CreationGalleryFilter.all
                          : filter ?? CreationGalleryFilter.all;
                      _showArticles = filter == null && !selected;
                    });
                  },
          ),
        ),
      );
    }

    final title = Text(
      l10n.creationGallery,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 15, fontWeight: AppFontWeights.semibold),
    );
    return PopScope(
      canPop: !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !mobileRecords) dismissSelection();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.desktop)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 16, 0),
              child: LayoutBuilder(
                builder: (context, box) {
                  final heading = Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.onToggleRail case final toggle?)
                        IosIconButton(
                          icon: Lucide.panelLeft,
                          tooltip: l10n.creationTopics,
                          onTap: toggle,
                        ),
                      Flexible(child: title),
                    ],
                  );
                  if (box.maxWidth < 540) {
                    return Column(
                      children: [
                        SizedBox(
                          height: 48,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: heading,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(flex: 2, child: search),
                            ],
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: SizedBox(width: 210, child: tabs),
                        ),
                      ],
                    );
                  }
                  return SizedBox(
                    height: 52,
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(child: heading),
                              const SizedBox(width: 12),
                              SizedBox(width: 195, child: tabs),
                            ],
                          ),
                        ),
                        ListenableBuilder(
                          listenable: _searchFocus,
                          child: search,
                          builder: (context, child) => AnimatedContainer(
                            duration: handoffDuration(context, 200),
                            curve: handoffCurve,
                            width: box.maxWidth < 670
                                ? 162
                                : _searchFocus.hasFocus
                                ? 280
                                : 220,
                            child: child,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
          else if (AppBrand.isVio)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 7),
              child: Row(
                children: [
                  for (final (filter, icon, label) in [
                    (
                      CreationGalleryFilter.images,
                      LucideIcons.image400,
                      l10n.creationFilterImages,
                    ),
                    (
                      CreationGalleryFilter.videos,
                      LucideIcons.video400,
                      l10n.creationFilterVideos,
                    ),
                    (
                      null,
                      LucideIcons.fileText400,
                      l10n.creationFilterArticles,
                    ),
                  ])
                    Expanded(
                      child: Center(child: mobileFilter(filter, icon, label)),
                    ),
                  const SizedBox(width: 8),
                  if (_selecting)
                    _buildSelectAllButton(l10n, items, selectedItems.length)
                  else
                    mobileFilter(
                      CreationGalleryFilter.favorites,
                      LucideIcons.heart400,
                      l10n.creationFilterFavorites,
                    ),
                ],
              ),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Row(
                children: [
                  for (final (i, label) in labels.indexed)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: Semantics(
                        selected: _filter.index == i,
                        button: true,
                        child: IosCardPress(
                          baseColor: _filter.index == i
                              ? colors.onSurface
                              : context.appColors.surfaceFill,
                          duration: handoffDuration(context, 160),
                          focusable: true,
                          borderRadius: BorderRadius.circular(16),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          onTap: () => setFilter(i),
                          child: SizedBox(
                            height: 32,
                            child: Row(
                              children: [
                                if (i == 3) ...[
                                  Icon(
                                    LucideIcons.star,
                                    size: 13,
                                    color: _filter.index == i
                                        ? colors.surface
                                        : colors.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 5),
                                ],
                                Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                    color: _filter.index == i
                                        ? colors.surface
                                        : colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          Expanded(
            child: _showArticles
                ? _CreationArticles(chat: chat, query: query)
                : items.isEmpty
                ? SingleChildScrollView(
                    padding: EdgeInsets.only(
                      top: widget.desktop ? 96 : 48,
                      bottom: mobileRecords
                          ? 12
                          : CreationDockInset.bottomOf(context, 140),
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _filter == CreationGalleryFilter.favorites
                                ? AppBrand.isVio
                                      ? LucideIcons.heart400
                                      : LucideIcons.star300
                                : LucideIcons.images300,
                            color: colors.onSurface.withValues(alpha: .42),
                            size: widget.desktop ? 56 : 48,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            query.trim().isNotEmpty
                                ? l10n.creationGalleryNoResults
                                : _filter == CreationGalleryFilter.favorites
                                ? l10n.creationFavoritesEmpty
                                : media.galleryCount == 0
                                ? l10n.creationGalleryEmpty
                                : l10n.creationGalleryNoResults,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = widget.desktop
                          ? ((constraints.maxWidth - 48) ~/ 170).clamp(2, 4)
                          : _mobileColumns;
                      final grid = GridView.builder(
                        key: ValueKey((_filter, query)),
                        controller: mobileRecords ? _gridScroll : null,
                        physics:
                            _touchPositions.length >= 2 ||
                                _rectangleAnchor != null ||
                                _reorderId != null
                            ? const NeverScrollableScrollPhysics()
                            : null,
                        padding: EdgeInsets.fromLTRB(
                          widget.desktop ? 24 : 10,
                          widget.desktop ? 8 : 0,
                          widget.desktop ? 24 : 10,
                          mobileRecords
                              ? 8
                              : CreationDockInset.bottomOf(context, 168),
                        ),
                        gridDelegate: !widget.desktop
                            ? SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                mainAxisSpacing: 6,
                                crossAxisSpacing: 6,
                              )
                            : _MasonryDelegate(
                                columns: columns,
                                ratios: [
                                  for (final item in items) _galleryRatio(item),
                                ],
                              ),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final batch = media.batch(item.batchId);
                          final conversationId = batch?.conversationId;
                          final title = conversationId == null
                              ? null
                              : conversationTitle(conversationId);
                          return CreationArtworkTile(
                            key: ValueKey(item.id),
                            item: item,
                            galleryTile: true,
                            desktop: widget.desktop,
                            marked: _selecting
                                ? _selected.contains(item.id)
                                : null,
                            dragTarget: _reorderTarget == item.id,
                            onSelectStart: mobileRecords && !_deleting
                                ? (details) => _startRectangle(
                                    index,
                                    items,
                                    details.globalPosition,
                                  )
                                : null,
                            onSelectUpdate: mobileRecords && !_deleting
                                ? (details) {
                                    if (_rectangleAnchor == null) return;
                                    _updateRectangle(
                                      items,
                                      details.globalPosition,
                                    );
                                    _scrollAtDragEdge(items);
                                  }
                                : null,
                            onSelectEnd: mobileRecords && !_deleting
                                ? (_) {
                                    if (_rectangleAnchor != null) {
                                      _finishGesture();
                                    }
                                  }
                                : null,
                            onReorderStart: mobileRecords && !_selecting
                                ? (details) => setState(() {
                                    _reorderId = item.id;
                                    _reorderPointer =
                                        _touchPositions.keys.firstOrNull;
                                    _reorderAnchor = details.globalPosition;
                                    _dragPosition = details.globalPosition;
                                    _reorderTarget = item.id;
                                  })
                                : null,
                            showSource: batch?.source == GenerationSource.chat,
                            sourceLabel: batch?.topicId == null
                                ? title != null && title.trim().isNotEmpty
                                      ? l10n.creationChatSource(title)
                                      : l10n.creationRecentChat
                                : media.topic(batch!.topicId!)?.title,
                            onMenu: (anchor) => showCreationArtworkMenu(
                              galleryContext,
                              item,
                              desktop: widget.desktop,
                              gallery: items,
                              onOpenTopic: widget.onOpenTopic,
                              anchor: anchor,
                            ),
                            onOpen: () {
                              if (_deleting || _suppressPreview) return;
                              if (_reorderId != null) {
                                if (_reorderPointer == null) _finishGesture();
                              } else if (_selecting) {
                                setState(() {
                                  if (!_selected.add(item.id)) {
                                    _selected.remove(item.id);
                                  }
                                });
                              } else {
                                showCreationLightbox(
                                  galleryContext,
                                  item,
                                  desktop: widget.desktop,
                                  gallery: items,
                                  onOpenTopic: widget.onOpenTopic,
                                );
                              }
                            },
                            onEdit: () => showCreationLightbox(
                              galleryContext,
                              item,
                              desktop: widget.desktop,
                              gallery: items,
                              onOpenTopic: widget.onOpenTopic,
                              startEditing: true,
                            ),
                          );
                        },
                      );
                      final dragItem = _reorderId == null
                          ? null
                          : media.item(_reorderId!);
                      final dragBox = _gridKey.currentContext
                          ?.findRenderObject();
                      final point =
                          dragBox is RenderBox && _dragPosition != null
                          ? dragBox.globalToLocal(_dragPosition!)
                          : null;
                      return !mobileRecords
                          ? grid
                          : Listener(
                              key: _gridKey,
                              behavior: HitTestBehavior.opaque,
                              onPointerDown: (event) =>
                                  _gridPointer(event, media, items),
                              onPointerMove: (event) =>
                                  _gridPointer(event, media, items),
                              onPointerUp: (event) =>
                                  _gridPointer(event, media, items),
                              onPointerCancel: (event) =>
                                  _gridPointer(event, media, items),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  grid,
                                  if (dragItem != null && point != null)
                                    Positioned(
                                      left: point.dx - 33,
                                      top: point.dy - 42,
                                      width: 66,
                                      height: 66,
                                      child: IgnorePointer(
                                        child: Opacity(
                                          opacity: .82,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: CreationMediaCover(
                                              dragItem,
                                              thumbnail: true,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            );
                    },
                  ),
          ),
          if (_selecting) _buildSelectionActions(l10n, media, selectedItems),
        ],
      ),
    );
  }
}

class _CreationArticles extends StatefulWidget {
  const _CreationArticles({required this.chat, required this.query});

  final ChatService? chat;
  final String query;

  @override
  State<_CreationArticles> createState() => _CreationArticlesState();
}

class _CreationArticlesState extends State<_CreationArticles> {
  late final _articles = widget.chat?.listArticleAttachments();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final query = widget.query.trim().toLowerCase();
    return FutureBuilder<List<ChatArticleAttachment>>(
      future: _articles,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final articles = [
          for (final file in snapshot.data ?? const <ChatArticleAttachment>[])
            if (file.name.toLowerCase().contains(query) ||
                file.conversationTitle.toLowerCase().contains(query))
              file,
        ];
        if (snapshot.hasError || articles.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              snapshot.hasError
                  ? l10n.creationActionFailed
                  : l10n.creationGalleryNoResults,
              textAlign: TextAlign.center,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 8),
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final file = articles[index];
            return ListTile(
              leading: const Icon(LucideIcons.fileText400),
              title: Text(
                file.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                file.conversationTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => ChatActionBus.instance.fireNavigation(
                OpenConversationMessage(file.conversationId, file.messageId),
              ),
            );
          },
        );
      },
    );
  }
}

double _galleryRatio(GenerationItemRow item) {
  final width = item.width;
  final height = item.height;
  return width != null && height != null && width > 0 && height > 0
      ? (width / height).clamp(.52, 2.4)
      : item.mode == MediaMode.video
      ? 16 / 9
      : 1;
}

class CreationArtworkTile extends StatefulWidget {
  const CreationArtworkTile({
    super.key,
    required this.item,
    required this.desktop,
    this.galleryTile = false,
    required this.onOpen,
    this.sourceLabel,
    this.draftTopicId,
    this.onMenu,
    this.onEdit,
    this.showSource = false,
    this.marked,
    this.dragTarget = false,
    this.onSelectStart,
    this.onSelectUpdate,
    this.onSelectEnd,
    this.onReorderStart,
  });

  final GenerationItemRow item;
  final bool desktop;
  final bool galleryTile;
  final VoidCallback onOpen;
  final String? sourceLabel, draftTopicId;
  final ValueChanged<Rect?>? onMenu;
  final VoidCallback? onEdit;
  final bool showSource;
  final bool? marked;
  final bool dragTarget;
  final GestureLongPressStartCallback? onSelectStart;
  final GestureLongPressMoveUpdateCallback? onSelectUpdate;
  final GestureLongPressEndCallback? onSelectEnd;
  final GestureTapDownCallback? onReorderStart;

  @override
  State<CreationArtworkTile> createState() => _CreationArtworkTileState();
}

class _CreationArtworkTileState extends State<CreationArtworkTile> {
  bool _hovered = false, _focused = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final showTools = widget.desktop && (_hovered || _focused);
    final l10n = AppLocalizations.of(context)!;
    final media = context.read<MediaCreationController>();
    void openMenu([Rect? anchor]) {
      if (widget.onMenu case final callback?) {
        callback(anchor);
      } else {
        showCreationArtworkMenu(
          context,
          item,
          desktop: widget.desktop,
          draftTopicId: widget.draftTopicId,
          anchor: anchor,
        );
      }
    }

    return Focus(
      skipTraversal: !widget.desktop,
      onFocusChange: (value) => setState(() => _focused = value),
      onKeyEvent: (node, event) {
        if (!node.hasPrimaryFocus ||
            event is! KeyDownEvent ||
            (event.logicalKey != LogicalKeyboardKey.enter &&
                event.logicalKey != LogicalKeyboardKey.space)) {
          return KeyEventResult.ignored;
        }
        widget.onOpen();
        return KeyEventResult.handled;
      },
      child: MouseRegion(
        onEnter: widget.desktop ? (_) => setState(() => _hovered = true) : null,
        onExit: widget.desktop ? (_) => setState(() => _hovered = false) : null,
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: widget.onOpen,
          onDoubleTapDown: widget.onReorderStart,
          onSecondaryTapDown: widget.desktop
              ? (details) => openMenu(details.globalPosition & Size.zero)
              : null,
          onLongPress: widget.desktop || widget.onSelectStart != null
              ? null
              : openMenu,
          onLongPressStart: widget.onSelectStart,
          onLongPressMoveUpdate: widget.onSelectUpdate,
          onLongPressEnd: widget.onSelectEnd,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
              widget.galleryTile
                  ? widget.desktop
                        ? 12
                        : 8
                  : 16,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                CreationMediaCover(item, thumbnail: widget.galleryTile),
                if (widget.marked == true || widget.dragTarget)
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.primary,
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                if (widget.marked case final selected?)
                  PositionedDirectional(
                    top: 6,
                    end: 6,
                    child: Icon(
                      selected
                          ? LucideIcons.circleCheck400
                          : LucideIcons.circle400,
                      size: 20,
                      color: Colors.white,
                      shadows: const [
                        Shadow(color: Colors.black87, blurRadius: 4),
                      ],
                    ),
                  ),
                if (widget.desktop)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: CreationHoverActions(
                      visible: showTools,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Color(0x5c000000)],
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(5, 38, 5, 5),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final width = constraints.maxWidth;
                            final size = width < 150 ? 26.0 : 30.0;
                            Widget button(
                              IconData icon,
                              String label,
                              VoidCallback tap, {
                              bool showLabel = false,
                            }) => DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: .18),
                                borderRadius: BorderRadius.circular(size / 2),
                              ),
                              child: IosIconButton(
                                builder: (color) => Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(icon, color: color, size: 14),
                                    if (showLabel) ...[
                                      const SizedBox(width: 4),
                                      Text(
                                        label,
                                        style: TextStyle(
                                          color: color,
                                          fontSize: 12.5,
                                          fontWeight: AppFontWeights.semibold,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                color: Colors.white,
                                borderRadius: size / 2,
                                minSize: size,
                                tooltip: showLabel ? null : label,
                                padding: EdgeInsets.symmetric(
                                  horizontal: showLabel ? 9 : 4,
                                  vertical: 4,
                                ),
                                onTap: tap,
                              ),
                            );
                            final edit = media.editingModel(item) != null;
                            return FittedBox(
                              fit: BoxFit.scaleDown,
                              child: SizedBox(
                                width: math.max(width, 120),
                                child: Row(
                                  spacing: 3,
                                  children: [
                                    if (edit)
                                      button(
                                        Lucide.Pencil,
                                        l10n.creationEditImage,
                                        widget.onEdit ??
                                            () => showCreationLightbox(
                                              context,
                                              item,
                                              desktop: true,
                                              draftTopicId: widget.draftTopicId,
                                              startEditing: true,
                                            ),
                                        showLabel: width >= 220,
                                      ),
                                    Expanded(
                                      child: Text(
                                        widget.sourceLabel ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    button(
                                      AppBrand.isVio
                                          ? LucideIcons.heart400
                                          : item.favorite
                                          ? LucideIcons.starOff
                                          : LucideIcons.star,
                                      item.favorite
                                          ? l10n.creationUnfavorite
                                          : l10n.creationFavorite,
                                      () => toggleCreationArtworkFavorite(
                                        context,
                                        media,
                                        item,
                                      ),
                                    ),
                                    if (item.mode == MediaMode.image)
                                      button(
                                        LucideIcons.imagePlus,
                                        l10n.creationUseReference,
                                        () => addCreationReferences(
                                          context,
                                          media,
                                          widget.draftTopicId,
                                          [item.path],
                                        ),
                                      ),
                                    Builder(
                                      builder: (anchor) => button(
                                        Lucide.Ellipsis,
                                        l10n.chatMessageWidgetMoreTooltip,
                                        () {
                                          final box =
                                              anchor.findRenderObject()!
                                                  as RenderBox;
                                          openMenu(
                                            Rect.fromPoints(
                                              box.localToGlobal(Offset.zero),
                                              box.localToGlobal(
                                                box.size.bottomRight(
                                                  Offset.zero,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                if (widget.showSource && widget.sourceLabel != null)
                  PositionedDirectional(
                    start: 6,
                    end: 6,
                    bottom: 6,
                    child: CreationHoverActions(
                      visible: !showTools,
                      child: Text(
                        widget.sourceLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          shadows: [Shadow(blurRadius: 6, color: Colors.black)],
                        ),
                      ),
                    ),
                  ),
                if (item.favorite)
                  Positioned(
                    top: 7,
                    right: 7,
                    child: CreationHoverActions(
                      visible: !showTools,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.black38,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(5),
                          child: Icon(
                            AppBrand.isVio
                                ? LucideIcons.heart400
                                : LucideIcons.star,
                            color: Color(0xffffd86b),
                            size: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MasonryDelegate extends SliverGridDelegate {
  _MasonryDelegate({required this.columns, required this.ratios});

  final int columns;
  final List<double> ratios;
  double? _width;
  bool? _reverse;
  _MasonryLayout? _cached;

  @override
  SliverGridLayout getLayout(SliverConstraints constraints) {
    final width = constraints.crossAxisExtent;
    final reverse = axisDirectionIsReversed(constraints.crossAxisDirection);
    if (_width == width && _reverse == reverse && _cached != null) {
      return _cached!;
    }
    const gap = 10.0;
    final tileWidth = math.max(1.0, (width - gap * (columns - 1)) / columns);
    final heights = List.filled(columns, 0.0);
    final positions = <SliverGridGeometry>[];
    final bottoms = <double>[];
    for (final ratio in ratios) {
      var column = 0;
      for (var index = 1; index < columns; index++) {
        if (heights[index] < heights[column]) column = index;
      }
      final left =
          (reverse ? columns - 1 - column : column) * (tileWidth + gap);
      final top = heights[column];
      final height = tileWidth / ratio;
      positions.add(
        SliverGridGeometry(
          scrollOffset: top,
          crossAxisOffset: left,
          mainAxisExtent: height,
          crossAxisExtent: tileWidth,
        ),
      );
      bottoms.add(math.max(top + height, bottoms.lastOrNull ?? 0));
      heights[column] += height + gap;
    }
    _width = width;
    _reverse = reverse;
    return _cached = _MasonryLayout(positions, bottoms);
  }

  @override
  bool shouldRelayout(_MasonryDelegate oldDelegate) =>
      columns != oldDelegate.columns || !listEquals(ratios, oldDelegate.ratios);
}

class _MasonryLayout extends SliverGridLayout {
  const _MasonryLayout(this.positions, this.bottoms);

  final List<SliverGridGeometry> positions;
  final List<double> bottoms;

  @override
  int getMinChildIndexForScrollOffset(double scrollOffset) => _firstIndex(
    (index) => bottoms[index] >= scrollOffset,
  ).clamp(0, math.max(0, positions.length - 1));

  @override
  int getMaxChildIndexForScrollOffset(double scrollOffset) => math.max(
    0,
    _firstIndex((index) => positions[index].scrollOffset > scrollOffset) - 1,
  );

  int _firstIndex(bool Function(int) predicate) {
    var low = 0;
    var high = positions.length;
    while (low < high) {
      final middle = (low + high) ~/ 2;
      if (predicate(middle)) {
        high = middle;
      } else {
        low = middle + 1;
      }
    }
    return low;
  }

  @override
  SliverGridGeometry getGeometryForChildIndex(int index) => positions[index];

  @override
  double computeMaxScrollOffset(int childCount) =>
      childCount == 0 ? 0 : bottoms[childCount - 1];
}
