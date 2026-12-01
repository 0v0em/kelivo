import 'creation_reference_actions.dart';
import 'creation_menu.dart';
import 'creation_controls.dart';
import 'creation_picker.dart';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' show ImageByteFormat, ImageFilter, TileMode;
import 'dart:ui' as ui show Image;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/rendering.dart' show OffsetLayer, RenderRepaintBoundary;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:super_clipboard/super_clipboard.dart';
import 'package:super_drag_and_drop/super_drag_and_drop.dart' as drag;

import '../../../core/app_brand.dart';
import '../../../core/database/app_database.dart';
import '../../../core/services/native_file_save.dart';
import '../../../core/models/media_creation.dart';
import '../../../core/services/media/media_models.dart';
import '../../../core/services/media/media_request.dart';
import '../../../core/services/chat/chat_service.dart';
import '../../../desktop/desktop_context_menu.dart';
import '../../../desktop/hotkeys/chat_action_bus.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/action_sheet.dart';
import '../../../shared/widgets/plain_text_input.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../shared/widgets/sliding_segmented_tabs.dart';
import '../../../shared/widgets/snackbar.dart';
import '../../../theme/app_font_weights.dart';
import '../../../utils/sandbox_path_resolver.dart';
import '../../../utils/safe_resize_image.dart';
import '../providers/media_creation_controller.dart';
import '../../home/widgets/conversation_rename_dialog.dart';
import '../../home/widgets/model_icon.dart';
import 'creation_video_player.dart';

typedef OpenCreationTopic = void Function(String topicId, String batchId);
typedef _LightboxDestination = ({String topicId, String batchId});

Future<void> showCreationLightbox(
  BuildContext context,
  GenerationItemRow item, {
  required bool desktop,
  List<GenerationItemRow>? gallery,
  String? draftTopicId,
  OpenCreationTopic? onOpenTopic,
  bool startEditing = false,
  bool fromChat = false,
}) async {
  final media = context.read<MediaCreationController>();
  if (SandboxPathResolver.resolveForIo(item.path) == null) {
    showAppSnackBar(
      context,
      type: NotificationType.error,
      message: AppLocalizations.of(context)!.creationActionFailed,
    );
    return;
  }
  final topicId = media.batch(item.batchId)?.topicId;
  final deck =
      gallery ??
      (topicId == null ? media.itemsFor(item.batchId) : media.worksFor(topicId))
          .where((candidate) => candidate.status == GenerationItemStatus.ready)
          .toList();
  final destination = await Navigator.of(context, rootNavigator: true)
      .push<_LightboxDestination>(
        PageRouteBuilder<_LightboxDestination>(
          opaque: false,
          barrierColor: desktop ? Colors.black.withValues(alpha: .9) : null,
          transitionDuration: handoffDuration(context, desktop ? 200 : 225),
          reverseTransitionDuration: handoffDuration(
            context,
            desktop ? 160 : 180,
          ),
          pageBuilder: (_, _, _) => _CreationLightbox(
            item: item,
            deck: deck,
            controller: media,
            desktop: desktop,
            draftTopicId: draftTopicId,
            canOpenTopic: gallery != null && onOpenTopic != null,
            startEditing: startEditing,
            fromChat: fromChat,
          ),
          transitionsBuilder: (_, animation, _, child) {
            if (desktop) {
              return AnimatedBuilder(
                animation: animation,
                child: child,
                builder: (_, content) => CreationGlassReveal(
                  progress: animation.value,
                  sigma: 18,
                  child: content!,
                ),
              );
            }
            final progress = animation.drive(
              CurveTween(curve: Curves.easeOutCubic),
            );
            return FadeTransition(
              opacity: progress,
              child: ScaleTransition(
                scale: progress.drive(Tween(begin: 0.975, end: 1.0)),
                child: child,
              ),
            );
          },
        ),
      );
  if (destination != null && context.mounted) {
    onOpenTopic?.call(destination.topicId, destination.batchId);
  }
}

class _CreationLightbox extends StatefulWidget {
  const _CreationLightbox({
    required this.item,
    required this.deck,
    required this.controller,
    required this.desktop,
    required this.canOpenTopic,
    required this.startEditing,
    required this.fromChat,
    this.draftTopicId,
  });

  final GenerationItemRow item;
  final List<GenerationItemRow> deck;
  final MediaCreationController controller;
  final bool desktop, canOpenTopic, startEditing, fromChat;
  final String? draftTopicId;

  @override
  State<_CreationLightbox> createState() => _CreationLightboxState();
}

class _CreationLightboxState extends State<_CreationLightbox>
    with SingleTickerProviderStateMixin {
  final _transform = TransformationController();
  late final AnimationController _zoomMotion;
  Matrix4Tween? _zoomTween;
  final _artworkViewport = GlobalKey();
  final _artworkPicture = GlobalKey();
  final _editFocus = FocusNode();
  final _thumbs = ScrollController();
  late final _deck = widget.deck.any((item) => item.id == widget.item.id)
      ? widget.deck.toList()
      : [widget.item];
  late int _index = _deck.indexWhere((item) => item.id == widget.item.id);
  bool _editing = false;
  bool _zoomed = false;
  bool _detailsExpanded = false;
  Offset _dragStart = Offset.zero;
  Offset _dragOffset = Offset.zero;
  bool _trackingPage = false;
  bool _pinching = false;
  bool _savingScreenshot = false;
  int _rotationStep = 0;
  Offset _doubleTapPosition = Offset.zero;
  double _pageExtent = 0;
  int? _settlingPage;
  static const _pageGap = 8.0;

  @override
  void initState() {
    super.initState();
    _zoomMotion = AnimationController(vsync: this)
      ..addListener(_updateZoomMotion);
    _transform.addListener(_scaleChanged);
    _editFocus.addListener(_editFocusChanged);
    if (widget.startEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _toggleEdit();
      });
    }
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _scrollThumb(animated: false),
    );
  }

  @override
  void dispose() {
    _zoomMotion.dispose();
    _transform.removeListener(_scaleChanged);
    _transform.dispose();
    _editFocus.removeListener(_editFocusChanged);
    _editFocus.dispose();
    _thumbs.dispose();
    super.dispose();
  }

  MediaCreationController get _media => widget.controller;
  bool get desktop => widget.desktop;
  bool get _compactMobile => AppBrand.isVio && !desktop;
  GenerationItemRow get _item => _media.item(_deck[_index].id) ?? _deck[_index];
  bool get _slidesPictures => _compactMobile && _item.mode == MediaMode.image;

  void _scaleChanged() {
    final zoomed = !_atFitScale;
    if (zoomed != _zoomed) setState(() => _zoomed = zoomed);
  }

  void _editFocusChanged() => setState(() {});

  void _scrollThumb({bool animated = true}) {
    if (!_thumbs.hasClients) return;
    final side = desktop ? 48.0 : 44.0;
    var center = (desktop ? 14 : 16) + side / 2;
    for (var i = 0; i < _index; i++) {
      center +=
          side +
          (_deck[i].batchId == _deck[i + 1].batchId ? (desktop ? 8 : 6) : 13);
    }
    final target = (center - _thumbs.position.viewportDimension / 2).clamp(
      0.0,
      _thumbs.position.maxScrollExtent,
    );
    if (!animated || MediaQuery.disableAnimationsOf(context)) {
      _thumbs.jumpTo(target);
    } else {
      _thumbs.animateTo(
        target,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _switch(int index) {
    if (index < 0 || index >= _deck.length || index == _index) return;
    _stopZoomMotion();
    _transform.value = Matrix4.identity();
    setState(() {
      _index = index;
      _editing = false;
      _detailsExpanded = false;
      _dragOffset = Offset.zero;
      _settlingPage = null;
    });
    _scrollThumb();
  }

  void _dismissPreview() {
    if (ModalRoute.of(context)?.isCurrent == true) {
      Navigator.of(context).pop();
    }
  }

  bool get _atFitScale => _transform.value.getMaxScaleOnAxis() <= 1.000001;

  void _escape() {
    if (_editFocus.hasFocus) {
      _editFocus.unfocus();
    } else if (_editing) {
      setState(() => _editing = false);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _jump(String topicId, String batchId) {
    Navigator.of(
      context,
    ).pop<_LightboxDestination>((topicId: topicId, batchId: batchId));
  }

  Future<void> _toggleEdit() async {
    final source = _item;
    final model = _media.editingModel(source);
    if (model == null) return;
    if (desktop) {
      setState(() => _editing = !_editing);
      return;
    }
    final batchId = await showCreationPicker<String>(
      context,
      desktop: false,
      darkSheet: true,
      title: AppLocalizations.of(context)!.creationEditImage,
      builder: (sheet) => _CreationEditForm(
        media: _media,
        item: source,
        model: model,
        focus: _editFocus,
        desktop: false,
        onSubmitted: (id) => Navigator.of(sheet).pop(id),
      ),
    );
    if (batchId != null) _finishEdit(source, batchId);
  }

  void _finishEdit(GenerationItemRow source, String id) {
    if (!mounted) return;
    final topicId = _media.batch(source.batchId)?.topicId;
    final l10n = AppLocalizations.of(context)!;
    showAppSnackBar(
      context,
      type: NotificationType.success,
      message: l10n.creationEditStarted,
    );
    if (widget.canOpenTopic && topicId != null) {
      _jump(topicId, id);
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _delete(GenerationItemRow item) async {
    if (!await _deleteArtwork(context, _media, item) || !mounted) return;
    _deck.removeWhere((candidate) => candidate.id == item.id);
    if (_deck.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    _stopZoomMotion();
    _transform.value = Matrix4.identity();
    setState(() {
      _index = _index.clamp(0, _deck.length - 1);
      _editing = false;
      _detailsExpanded = false;
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _media,
    builder: (context, _) {
      final item = _item;
      final batch = _media.batch(item.batchId);
      final editModel = _media.editingModel(item);
      void favorite() => toggleCreationArtworkFavorite(context, _media, item);
      final hideChrome =
          _dragOffset.dy != 0 || (!_slidesPictures && _dragOffset.dx != 0);
      Widget chrome(Widget child) => desktop
          ? child
          : IgnorePointer(
              ignoring: _dragOffset != Offset.zero,
              child: AnimatedOpacity(
                opacity: hideChrome ? 0 : 1,
                duration: handoffDuration(context, 160),
                child: child,
              ),
            );
      final contents = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          chrome(
            LayoutBuilder(
              builder: (context, constraints) => _header(
                context,
                item,
                batch,
                editModel,
                favorite,
                constraints.maxWidth,
              ),
            ),
          ),
          Expanded(child: _canvas(context, item)),
          chrome(
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: desktop
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.stretch,
              children: [
                if (_compactMobile)
                  _mobileDetails(context, item, batch)
                else if (!desktop && batch != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
                    child: Text(
                      batch.prompt,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        height: 1.55,
                      ),
                    ),
                  ),
                if (!_compactMobile)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: desktop ? 4 : 8),
                    child: _thumbnailStrip(),
                  ),
                if (desktop)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 18),
                    child: _counter(),
                  ),
                if (!desktop)
                  _mobileToolbar(
                    context,
                    item,
                    canEdit: editModel != null,
                    onFavorite: favorite,
                  ),
              ],
            ),
          ),
        ],
      );
      final stage = Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: _dismissPreview,
          ),
          contents,
        ],
      );
      final narrow = MediaQuery.sizeOf(context).width < 960;
      final panel = desktop && _editing && editModel != null
          ? _EditPanelIn(
              child: SizedBox(
                width:
                    (narrow
                            ? MediaQuery.sizeOf(context).width
                            : MediaQuery.sizeOf(context).width * .40)
                        .clamp(220.0, 360.0),
                child: ColoredBox(
                  color: const Color(0xff1c1c1e),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: _CreationEditForm(
                      key: ValueKey(item.id),
                      media: _media,
                      item: item,
                      model: editModel,
                      focus: _editFocus,
                      desktop: true,
                      onClose: () => setState(() => _editing = false),
                      onSubmitted: (id) => _finishEdit(item, id),
                    ),
                  ),
                ),
              ),
            )
          : null;
      final body = SafeArea(
        child: panel == null
            ? stage
            : narrow
            ? Stack(
                children: [
                  Positioned.fill(child: stage),
                  Positioned.fill(
                    child: ModalBarrier(
                      color: Colors.black38,
                      onDismiss: () => setState(() => _editing = false),
                    ),
                  ),
                  PositionedDirectional(
                    end: 0,
                    top: 0,
                    bottom: 0,
                    child: panel,
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: stage),
                  panel,
                ],
              ),
      );
      return CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.escape): _escape,
          if (!_editFocus.hasFocus) ...{
            const SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
                _switch(_index - 1),
            const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
                _switch(_index + 1),
          },
          const SingleActivator(LogicalKeyboardKey.keyD, meta: true): favorite,
          const SingleActivator(LogicalKeyboardKey.keyD, control: true):
              favorite,
        },
        child: Focus(
          autofocus: true,
          child: Material(
            color: desktop
                ? Colors.transparent
                : Colors.black.withValues(
                    alpha: 1 - (_dragOffset.dy / 320).clamp(0.0, .55),
                  ),
            child: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.light,
              child: _compactMobile
                  ? Stack(
                      fit: StackFit.expand,
                      children: [_mobileBackdrop(item), body],
                    )
                  : body,
            ),
          ),
        ),
      );
    },
  );

  Widget _icon(
    IconData icon,
    String label,
    VoidCallback? onTap, {
    Color color = Colors.white,
  }) => IosIconButton(
    shape: BoxShape.circle,
    icon: icon,
    tooltip: label,
    color: color,
    size: 17,
    minSize: 34,
    onTap: onTap,
  );

  Widget _counter() => Text(
    '${_index + 1} / ${_deck.length}',
    style: TextStyle(
      color: desktop ? Colors.white54 : Colors.white70,
      fontSize: desktop ? 12 : 14,
    ),
  );

  Widget _header(
    BuildContext context,
    GenerationItemRow item,
    GenerationBatchRow? batch,
    MediaModelChoice? editModel,
    VoidCallback favorite,
    double availableWidth,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final topicId = batch?.topicId;
    final jump = widget.canOpenTopic && topicId != null;
    final conversationId = batch?.conversationId;
    final messageId = batch?.messageId;
    final conversation = conversationId == null
        ? null
        : context.read<ChatService?>()?.getConversation(conversationId);
    final jumpToChat =
        widget.canOpenTopic && conversation != null && messageId != null;
    void openChat() {
      Navigator.of(context).pop();
      ChatActionBus.instance.fireNavigation(
        OpenConversationMessage(
          conversationId!,
          messageId!,
          selectVersion: true,
        ),
      );
    }

    if (_compactMobile) {
      return _mobileHeader(
        context,
        item,
        batch,
        favorite,
        openSource: jump
            ? () => _jump(topicId, item.batchId)
            : jumpToChat
            ? openChat
            : null,
        sourceLabel: jump
            ? l10n.creationShowInTopic
            : l10n.creationShowInConversation,
      );
    }

    final toolbarScale = MediaQuery.textScalerOf(context).scale(13) / 13;
    final compactTools =
        desktop &&
        (availableWidth < 680 || availableWidth / toolbarScale < 680);
    final close = _icon(
      Lucide.X,
      MaterialLocalizations.of(context).closeButtonTooltip,
      () => Navigator.of(context).pop(),
    );
    final menu = Builder(
      builder: (anchor) => _icon(
        Lucide.Ellipsis,
        l10n.chatMessageWidgetMoreTooltip,
        () => _showArtworkMenu(
          anchor,
          [
            if ((!desktop || compactTools) && jump)
              ActionSheetItem(
                icon: LucideIcons.externalLink,
                label: l10n.creationShowInTopic,
                onTap: () => _jump(topicId, item.batchId),
              ),
            if ((!desktop || compactTools) && jumpToChat)
              ActionSheetItem(
                icon: LucideIcons.externalLink,
                label: l10n.creationShowInConversation,
                onTap: openChat,
              ),
            ..._artworkActions(
              context,
              _media,
              item,
              desktop: desktop,
              draftTopicId: widget.draftTopicId,
              includePrimary: compactTools,
              onEdit: _toggleEdit,
              onUseAsReference: () => _useAsReference(item),
              onDelete: () => _delete(item),
              onSendToChat: () => _sendToChat(item),
            ),
          ],
          desktop: desktop,
          title: batch?.prompt,
        ),
      ),
    );
    if (!desktop) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Row(
          children: [
            close,
            Expanded(child: Center(child: _counter())),
            menu,
          ],
        ),
      );
    }
    final topic = topicId == null ? null : _media.topic(topicId);
    final ratio = _readRatio(batch);
    if (compactTools) {
      return ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            Platform.isMacOS ? 75 : 8,
            8,
            8,
            0,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  batch?.prompt ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 13.5),
                ),
              ),
              _toolCapsule([
                if (editModel != null)
                  _icon(Lucide.Pencil, l10n.creationEditImage, _toggleEdit),
                menu,
              ]),
              const SizedBox(width: 8),
              _toolCapsule([close]),
            ],
          ),
        ),
      );
    }
    final material = MaterialLocalizations.of(context);
    final captions = [
      if (topic != null) topic.title,
      if (conversation != null) l10n.creationChatSource(conversation.title),
      if (batch != null) batch.modelId,
      ratio != 'auto' ? ratio : _artworkRatio(item, l10n),
      if (batch != null) material.formatCompactDate(batch.createdAt),
      if (batch != null)
        material.formatTimeOfDay(TimeOfDay.fromDateTime(batch.createdAt)),
      if (batch?.source == GenerationSource.edit) l10n.creationEditedResult,
    ];
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: EdgeInsets.fromLTRB(Platform.isMacOS ? 90 : 20, 10, 14, 0),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    batch?.prompt ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: AppFontWeights.semibold,
                    ),
                  ),
                  Row(
                    children: [
                      if (batch != null) ...[
                        CurrentModelIcon(
                          providerKey: batch.providerId,
                          modelId: batch.modelId,
                          withBackground: false,
                          iconScale: 1,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                      ],
                      Expanded(
                        child: Text(
                          captions.join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (jump || jumpToChat)
              _toolCapsule([
                if (jump)
                  Tooltip(
                    message: l10n.creationShowInTopic,
                    child: CreationAction(
                      small: true,
                      pill: true,
                      foreground: Colors.white,
                      icon: const Icon(LucideIcons.externalLink, size: 15),
                      onPressed: () => _jump(topicId, item.batchId),
                      child: Text(l10n.creationShowInTopic),
                    ),
                  ),
                if (jumpToChat)
                  _icon(
                    LucideIcons.externalLink,
                    l10n.creationShowInConversation,
                    openChat,
                  ),
              ]),
            _toolCapsule([
              if (editModel != null)
                CreationAction(
                  small: true,
                  pill: true,
                  fill: _editing ? Colors.white : Colors.transparent,
                  foreground: _editing ? Colors.black : Colors.white,
                  icon: const Icon(Lucide.Pencil, size: 14),
                  onPressed: _toggleEdit,
                  child: Text(l10n.creationEditImage),
                ),
              _icon(
                LucideIcons.star,
                item.favorite ? l10n.creationUnfavorite : l10n.creationFavorite,
                favorite,
                color: item.favorite ? const Color(0xffffd86b) : Colors.white,
              ),
              _icon(
                Lucide.Download,
                item.mode == MediaMode.image
                    ? l10n.creationSaveImage
                    : l10n.creationSaveVideo,
                () => saveCreationArtwork(context, item, desktop: true),
              ),
              _icon(
                Lucide.Share,
                l10n.creationShare,
                () => shareCreationArtwork(context, item),
              ),
              menu,
            ]),
            _toolCapsule([close]),
          ],
        ),
      ),
    );
  }

  Widget _toolCapsule(List<Widget> children) => DecoratedBox(
    decoration: BoxDecoration(
      color: const Color(0xf2303032),
      borderRadius: BorderRadius.circular(99),
      border: Border.all(color: Colors.white12),
      boxShadow: const [
        BoxShadow(color: Colors.black26, blurRadius: 18, offset: Offset(0, 6)),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 2,
        children: children,
      ),
    ),
  );

  void _updatePageDrag(Offset position) {
    final delta = position - _dragStart;
    final horizontal = delta.dx.abs() > delta.dy.abs();
    final offset = horizontal
        ? Offset(
            (delta.dx < 0 && _index == _deck.length - 1 ||
                    delta.dx > 0 && _index == 0)
                ? delta.dx * .2
                : delta.dx,
            0,
          )
        : Offset(0, delta.dy.clamp(0.0, double.infinity));
    final clamped = _slidesPictures && _pageExtent > 0
        ? Offset(offset.dx.clamp(-_pageExtent, _pageExtent), offset.dy)
        : offset;
    if (_dragOffset != clamped) setState(() => _dragOffset = clamped);
  }

  void _endPageDrag() {
    final offset = _dragOffset;
    _trackingPage = false;
    if (offset.dy > 100) {
      Navigator.of(context).pop();
      return;
    }
    if (offset == Offset.zero) return;
    if (offset.dx.abs() > 55 && _turnPage(offset.dx < 0 ? 1 : -1)) return;
    setState(() => _dragOffset = Offset.zero);
  }

  bool _turnPage(int step) {
    final target = _index + step;
    if (target < 0 || target >= _deck.length) return false;
    final end = Offset(-step * _pageExtent, 0);
    if (!_slidesPictures ||
        _pageExtent <= 0 ||
        _dragOffset == end ||
        handoffDuration(context, 220) == Duration.zero) {
      _switch(target);
    } else {
      setState(() {
        _settlingPage = target;
        _dragOffset = end;
      });
    }
    return true;
  }

  void _updatePictureGesture(ScaleUpdateDetails details) {
    if (details.pointerCount > 1 ||
        _transform.value.getMaxScaleOnAxis() > 1.02) {
      _trackingPage = false;
      if (_dragOffset != Offset.zero) setState(() => _dragOffset = Offset.zero);
    }
    if (_slidesPictures && details.pointerCount == 2 && _rotationStep == 0) {
      _pinching |= (details.scale - 1).abs() > .20;
      if (!_pinching && details.rotation.abs() >= math.pi / 6) {
        _rotationStep = details.rotation.isNegative ? -1 : 1;
      }
    }
    if (_trackingPage) _updatePageDrag(details.focalPoint);
  }

  Rect? _pictureRect(RenderBox viewport) {
    final picture = _artworkPicture.currentContext?.findRenderObject();
    if (picture is! RenderBox || !picture.attached || !picture.hasSize) {
      return null;
    }
    return MatrixUtils.transformRect(
      picture.getTransformTo(viewport),
      Offset.zero & picture.size,
    );
  }

  void _updateZoomMotion() {
    final tween = _zoomTween;
    if (tween != null) {
      _transform.value = tween.transform(
        Curves.easeOutCubic.transform(_zoomMotion.value),
      );
    }
  }

  void _stopZoomMotion() {
    _zoomMotion.stop();
    _zoomTween = null;
  }

  void _animatePictureZoom(Matrix4 target) {
    _stopZoomMotion();
    final duration = handoffDuration(context, 210);
    if (duration == Duration.zero) {
      _transform.value = target;
      return;
    }
    _zoomTween = Matrix4Tween(
      begin: Matrix4.copy(_transform.value),
      end: target,
    );
    _zoomMotion.duration = duration;
    _zoomMotion.forward(from: 0);
  }

  void _tapPicture(TapUpDetails details) {
    final viewport = _artworkViewport.currentContext?.findRenderObject();
    if (viewport is! RenderBox || !viewport.hasSize) return;
    final point = viewport.globalToLocal(details.globalPosition);
    final picture = _pictureRect(viewport);
    if (picture == null || !picture.contains(point)) {
      _dismissPreview();
      return;
    }
    if (!_atFitScale) {
      _animatePictureZoom(Matrix4.identity());
      return;
    }
    const zoom = 2.5;
    double center(double extent, double start, double end, double tap) {
      final low = extent - end * zoom;
      final high = -start * zoom;
      if (low > high) return (low + high) / 2;
      return (extent / 2 - tap * zoom).clamp(low, high);
    }

    _animatePictureZoom(
      Matrix4.diagonal3Values(zoom, zoom, 1)..setTranslationRaw(
        center(viewport.size.width, picture.left, picture.right, point.dx),
        center(viewport.size.height, picture.top, picture.bottom, point.dy),
        0,
      ),
    );
  }

  Future<void> _takeArtworkScreenshot() async {
    if (_savingScreenshot) return;
    final viewport = _artworkViewport.currentContext?.findRenderObject();
    if (viewport is! _ArtworkCaptureRenderBox || !viewport.hasSize) return;
    final picture = _pictureRect(viewport);
    if (picture == null ||
        !picture.contains(viewport.globalToLocal(_doubleTapPosition))) {
      return;
    }
    final area = picture.intersect(Offset.zero & viewport.size);
    if (area.isEmpty) return;
    _stopZoomMotion();
    final ratio = math.min(2.5, MediaQuery.devicePixelRatioOf(context));
    _savingScreenshot = true;
    try {
      await _runArtworkAction(context, () async {
        final image = await viewport.capture(area, ratio);
        final ByteData? bytes;
        try {
          bytes = await image.toByteData(format: ImageByteFormat.png);
        } finally {
          image.dispose();
        }
        if (bytes == null) throw StateError('Could not capture artwork');
        final temp = await getTemporaryDirectory();
        final directory = await temp.createTemp('ryan-artwork-');
        try {
          final name = 'Ryan-${DateTime.now().millisecondsSinceEpoch}';
          final file = File(p.join(directory.path, '$name.png'));
          await file.writeAsBytes(
            bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
          );
          await _saveArtworkToGallery(file.path, image: true);
        } finally {
          await directory.delete(recursive: true);
        }
        if (mounted) {
          showAppSnackBar(
            context,
            type: NotificationType.success,
            message: AppLocalizations.of(context)!.imageViewerPageSaveSuccess,
          );
        }
      });
    } finally {
      _savingScreenshot = false;
    }
  }

  Widget _picture(GenerationItemRow item, {bool active = true}) {
    final width = item.width, height = item.height;
    final knownSize =
        width != null && width > 0 && height != null && height > 0;
    final radius = BorderRadius.circular(
      _compactMobile
          ? 17
          : desktop
          ? 6
          : 4,
    );
    final image = IgnorePointer(
      // The native source also registers a long-press recognizer. Keep its
      // snapshot and image mounted, but let the viewer own every zoomed drag.
      ignoring: desktop && _zoomed,
      child: CreationDragOut(
        item: item,
        enabled: desktop,
        canDrag: () => _atFitScale,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: desktop
                ? const [
                    BoxShadow(
                      color: Colors.black54,
                      offset: Offset(0, 20),
                      blurRadius: 60,
                    ),
                  ]
                : null,
          ),
          child: ClipRRect(
            key: _compactMobile && active ? _artworkPicture : null,
            borderRadius: radius,
            child: CreationFileImage(
              item.path,
              key: ValueKey(item.id),
              fit: BoxFit.contain,
              fill: knownSize,
              fadeOnCacheHit: !_slidesPictures,
              viewer: true,
              zoomed: active && _zoomed,
            ),
          ),
        ),
      ),
    );
    final fitted = SizedBox.expand(
      child: knownSize
          ? Center(
              child: AspectRatio(aspectRatio: width / height, child: image),
            )
          : FittedBox(fit: BoxFit.contain, child: image),
    );
    return _compactMobile
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 5),
            child: fitted,
          )
        : fitted;
  }

  Widget _canvas(BuildContext context, GenerationItemRow item) {
    final l10n = AppLocalizations.of(context)!;
    Widget view;
    if (item.mode == MediaMode.video) {
      view = CreationVideoPlayer(
        key: ValueKey(item.id),
        item: item,
        cover: CreationMediaCover(item, playOverlay: false),
      );
      if (_compactMobile) {
        view = Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(17),
            child: view,
          ),
        );
      }
      if (!desktop) {
        view = GestureDetector(
          onPanStart: (d) => _dragStart = d.globalPosition,
          onPanUpdate: (d) => _updatePageDrag(d.globalPosition),
          onPanEnd: (_) => _endPageDrag(),
          onPanCancel: _endPageDrag,
          child: view,
        );
      }
    } else {
      view = InteractiveViewer(
        transformationController: _transform,
        minScale: 1,
        maxScale: 4,
        onInteractionStart: (d) {
          _stopZoomMotion();
          _dragStart = d.focalPoint;
          _pinching = false;
          _rotationStep = 0;
          _trackingPage =
              !desktop && _transform.value.getMaxScaleOnAxis() <= 1.02;
        },
        onInteractionUpdate: _updatePictureGesture,
        onInteractionEnd: (_) {
          if (_rotationStep != 0) {
            _turnPage(_rotationStep);
          } else if (_trackingPage) {
            _endPageDrag();
          }
        },
        child: _picture(item),
      );
      if (_slidesPictures) {
        view = _ArtworkCaptureBoundary(key: _artworkViewport, child: view);
      }
    }
    Widget arrow(IconData icon, String label, VoidCallback? tap) => SizedBox(
      width: MediaQuery.sizeOf(context).width < 650 ? 44 : 72,
      child: Center(
        child: Opacity(
          opacity: tap == null ? .25 : 1,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: Color(0x14ffffff),
              shape: BoxShape.circle,
            ),
            child: IosIconButton(
              shape: BoxShape.circle,
              icon: icon,
              color: Colors.white,
              tooltip: label,
              minSize: 40,
              size: 20,
              enabled: tap != null,
              onTap: tap,
            ),
          ),
        ),
      ),
    );
    return Row(
      children: [
        if (desktop)
          arrow(
            Lucide.ChevronLeft,
            l10n.creationPrevious,
            _index > 0 ? () => _switch(_index - 1) : null,
          ),
        Expanded(
          child: Padding(
            padding: desktop
                ? const EdgeInsets.only(top: 8, bottom: 12)
                : EdgeInsets.zero,
            child: ClipRect(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  _pageExtent = constraints.maxWidth + _pageGap;
                  final slides = _slidesPictures;
                  final currentView = item.mode == MediaMode.image
                      ? GestureDetector(
                          excludeFromSemantics: true,
                          behavior: HitTestBehavior.opaque,
                          onTap: slides ? null : _dismissPreview,
                          onTapUp: slides ? _tapPicture : null,
                          onDoubleTapDown: slides
                              ? (details) =>
                                    _doubleTapPosition = details.globalPosition
                              : null,
                          onDoubleTap: slides ? _takeArtworkScreenshot : null,
                          child: view,
                        )
                      : view;
                  return TweenAnimationBuilder<Offset>(
                    key: slides ? ValueKey(item.id) : null,
                    tween: Tween(end: _dragOffset),
                    duration:
                        _settlingPage != null || _dragOffset == Offset.zero
                        ? handoffDuration(context, slides ? 220 : 300)
                        : Duration.zero,
                    curve: handoffCurve,
                    onEnd: () {
                      if (_settlingPage case final index?) _switch(index);
                    },
                    builder: (context, offset, child) => Transform.translate(
                      offset: offset,
                      child: Transform.scale(
                        scale: 1 - (offset.dy / 1200).clamp(0.0, .24),
                        child: child,
                      ),
                    ),
                    child: slides
                        ? IgnorePointer(
                            ignoring: _settlingPage != null,
                            child: Stack(
                              fit: StackFit.expand,
                              clipBehavior: Clip.none,
                              children: [
                                for (final step in [-1, 1])
                                  if (_index + step >= 0 &&
                                      _index + step < _deck.length)
                                    Transform.translate(
                                      key: ValueKey(_deck[_index + step].id),
                                      offset: Offset(step * _pageExtent, 0),
                                      child: ExcludeSemantics(
                                        child: IgnorePointer(
                                          child: _neighbor(
                                            _deck[_index + step],
                                          ),
                                        ),
                                      ),
                                    ),
                                currentView,
                              ],
                            ),
                          )
                        : currentView,
                  );
                },
              ),
            ),
          ),
        ),
        if (desktop)
          arrow(
            Lucide.ChevronRight,
            l10n.creationNext,
            _index + 1 < _deck.length ? () => _switch(_index + 1) : null,
          ),
      ],
    );
  }

  Widget _neighbor(GenerationItemRow item) => item.mode == MediaMode.image
      ? _picture(item, active: false)
      : Center(child: CreationMediaCover(item, playOverlay: false));

  Widget _thumbnailStrip() {
    final size = desktop ? 48.0 : 44.0;
    return SizedBox(
      height: size,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: _dismissPreview,
        child: ListView.separated(
          shrinkWrap: desktop,
          separatorBuilder: (_, i) => _deck[i].batchId == _deck[i + 1].batchId
              ? SizedBox(width: desktop ? 8 : 6)
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 9,
                  ),
                  child: Container(width: 1, color: Colors.white24),
                ),
          controller: _thumbs,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: desktop ? 14 : 16),
          itemCount: _deck.length,
          itemBuilder: (context, index) => Semantics(
            button: true,
            selected: index == _index,
            label: MaterialLocalizations.of(
              context,
            ).tabLabel(tabIndex: index + 1, tabCount: _deck.length),
            child: IosCardPress(
              focusable: true,
              baseColor: Colors.transparent,
              borderRadius: BorderRadius.circular(9),
              onTap: () => _switch(index),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: index == _index ? Colors.white : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Opacity(
                    opacity: index == _index ? 1 : .55,
                    child: CreationMediaCover(
                      _deck[index],
                      thumbnail: true,
                      playOverlay: false,
                      cacheWidth:
                          (size * MediaQuery.devicePixelRatioOf(context))
                              .ceil(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mobileBackdrop(GenerationItemRow item) {
    final path =
        item.thumbnailPath ?? (item.mode == MediaMode.image ? item.path : null);
    return ExcludeSemantics(
      child: IgnorePointer(
        child: Opacity(
          opacity: 1 - (_dragOffset.dy / 240).clamp(0.0, 1.0),
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: Color(0xff28272c)),
              if (path != null)
                ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: 30,
                    sigmaY: 30,
                    tileMode: TileMode.clamp,
                  ),
                  child: CreationFileImage(path, cacheWidth: 160),
                ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x990d0e12),
                      Color(0xa4211e25),
                      Color(0xdd141318),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mobileHeader(
    BuildContext context,
    GenerationItemRow item,
    GenerationBatchRow? batch,
    VoidCallback onFavorite, {
    required VoidCallback? openSource,
    required String sourceLabel,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final image = item.mode == MediaMode.image;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Row(
        children: [
          IosIconButton(
            icon: Directionality.of(context) == TextDirection.ltr
                ? Lucide.ChevronLeft
                : Lucide.ChevronRight,
            size: 24,
            minSize: 46,
            color: Colors.white,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onTap: _dismissPreview,
          ),
          Expanded(child: Center(child: _counter())),
          Builder(
            builder: (anchor) => IosIconButton(
              icon: Lucide.Ellipsis,
              size: 22,
              minSize: 46,
              shape: BoxShape.circle,
              color: Colors.white,
              tooltip: l10n.chatMessageWidgetMoreTooltip,
              onTap: () => showCreationMenu(
                anchor,
                dark: true,
                items: [
                  DesktopContextMenuItem(
                    icon: Lucide.Pencil,
                    label: l10n.sideDrawerMenuRename,
                    onTap: () => _renameArtwork(item, batch),
                  ),
                  if (image)
                    DesktopContextMenuItem(
                      icon: Lucide.MessageCircle,
                      label: l10n.creationSendToChat,
                      onTap: () => _sendToChat(item),
                    ),
                  DesktopContextMenuItem(
                    icon: Lucide.Heart,
                    label: item.favorite
                        ? l10n.creationUnfavorite
                        : l10n.creationFavorite,
                    checked: item.favorite,
                    onTap: onFavorite,
                  ),
                  if (openSource != null)
                    DesktopContextMenuItem(
                      icon: LucideIcons.externalLink,
                      label: sourceLabel,
                      onTap: openSource,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _renameArtwork(
    GenerationItemRow item,
    GenerationBatchRow? batch,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final title = await showRenameDialog(
      context,
      initial: _media.artworkTitle(item.id) ?? batch?.prompt.trim() ?? '',
      hint: l10n.sideDrawerMenuRename,
    );
    if (title == null || !mounted) return;
    await _runArtworkAction(
      context,
      () => _media.renameArtwork(item.id, title),
    );
  }

  void _sendToChat(GenerationItemRow item) {
    Navigator.of(context).pop();
    _sendArtworkToChat(context, item);
  }

  void _useAsReference(GenerationItemRow item) {
    if (widget.fromChat) {
      _sendToChat(item);
      return;
    }
    final result = addCreationReferences(context, _media, widget.draftTopicId, [
      item.path,
    ]);
    if (result == CreationReferenceResult.added ||
        result == CreationReferenceResult.alreadyAdded) {
      Navigator.of(context).pop();
    }
  }

  Widget _mobileDetails(
    BuildContext context,
    GenerationItemRow item,
    GenerationBatchRow? batch,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final material = MaterialLocalizations.of(context);
    final prompt = batch?.prompt ?? '';
    final hasPrompt = prompt.trim().isNotEmpty;
    final customTitle = _media.artworkTitle(item.id);
    final title = customTitle ?? prompt.trim();
    final width = item.width;
    final height = item.height;
    final created = item.createdAt.toLocal();
    final caption = [
      if (batch != null && batch.modelId.isNotEmpty) batch.modelId,
      if (width != null && height != null && width > 0 && height > 0)
        '$width × $height',
      material.formatCompactDate(created),
      material.formatTimeOfDay(TimeOfDay.fromDateTime(created)),
    ].join(' · ');
    void copyPrompt() => _copyArtworkPrompt(context, prompt);
    void toggleDetails() =>
        setState(() => _detailsExpanded = !_detailsExpanded);
    Widget scrollPrompt(Widget text) => ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: math.min(126.0, MediaQuery.sizeOf(context).height * .18),
      ),
      child: SingleChildScrollView(child: text),
    );

    final expandTitle = _detailsExpanded && customTitle == null;
    final heading = Text(
      title,
      maxLines: expandTitle ? null : 1,
      overflow: expandTitle ? null : TextOverflow.ellipsis,
      style: TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontWeight: AppFontWeights.semibold,
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 2, 22, 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title.isNotEmpty)
            Row(
              children: [
                Expanded(
                  child: IosCardPress(
                    key: const ValueKey('creation-preview-prompt'),
                    baseColor: Colors.transparent,
                    focusable: hasPrompt,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    onTap: hasPrompt ? toggleDetails : null,
                    onLongPress: hasPrompt ? copyPrompt : null,
                    child: expandTitle ? scrollPrompt(heading) : heading,
                  ),
                ),
                if (hasPrompt)
                  IosIconButton(
                    icon: _detailsExpanded
                        ? Lucide.ChevronUp
                        : Lucide.ChevronDown,
                    size: 18,
                    color: Colors.white70,
                    minSize: 40,
                    tooltip: _detailsExpanded
                        ? l10n.chatMessageCollapseLongText
                        : l10n.chatMessageExpandLongText,
                    onTap: toggleDetails,
                  ),
              ],
            ),
          if (_detailsExpanded && customTitle != null && hasPrompt)
            IosCardPress(
              baseColor: Colors.transparent,
              onLongPress: copyPrompt,
              child: scrollPrompt(
                Text(prompt, style: const TextStyle(color: Colors.white)),
              ),
            ),
          Text(
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _mobileToolbar(
    BuildContext context,
    GenerationItemRow item, {
    required bool canEdit,
    required VoidCallback onFavorite,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final image = item.mode == MediaMode.image;
    final saveLabel = image ? l10n.creationSaveImage : l10n.creationSaveVideo;
    void save() => saveCreationArtwork(context, item, desktop: false);
    void share() => shareCreationArtwork(context, item);
    return Padding(
      padding: _compactMobile
          ? const EdgeInsets.fromLTRB(14, 4, 14, 8)
          : const EdgeInsets.fromLTRB(8, 4, 8, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: _compactMobile
            ? [
                _mobileAction(
                  Lucide.Download,
                  MaterialLocalizations.of(context).saveButtonLabel,
                  save,
                ),
                _mobileAction(Lucide.Share, l10n.creationShare, share),
                if (canEdit)
                  _mobileAction(
                    LucideIcons.squarePen400,
                    l10n.imageViewerPageEditButton,
                    _toggleEdit,
                  ),
                _mobileAction(
                  Lucide.Trash2,
                  l10n.chatHistoryPageDelete,
                  () => _delete(item),
                  color: const Color(0xffff9096),
                ),
              ]
            : [
                _mobileAction(
                  item.favorite ? LucideIcons.starOff : LucideIcons.star,
                  item.favorite
                      ? l10n.creationUnfavorite
                      : l10n.creationFavorite,
                  onFavorite,
                ),
                _mobileAction(Lucide.Download, saveLabel, save),
                _mobileAction(Lucide.Share, l10n.creationShare, share),
                if (canEdit)
                  _mobileAction(
                    Lucide.Pencil,
                    l10n.creationEditImage,
                    _toggleEdit,
                  ),
                if (image)
                  _mobileAction(
                    LucideIcons.send,
                    l10n.creationSendToChat,
                    () => _sendToChat(item),
                  ),
              ],
      ),
    );
  }

  Widget _mobileAction(
    IconData icon,
    String label,
    VoidCallback onTap, {
    Color color = Colors.white,
  }) => Expanded(
    child: IosCardPress(
      onTap: onTap,
      focusable: true,
      baseColor: Colors.transparent,
      padding: EdgeInsets.symmetric(
        horizontal: 4,
        vertical: _compactMobile ? 7 : 6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: _compactMobile ? 22 : 21),
          SizedBox(height: _compactMobile ? 4 : 3),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: color, fontSize: _compactMobile ? 12 : 11),
          ),
        ],
      ),
    ),
  );
}

String _artworkRatio(GenerationItemRow item, AppLocalizations l10n) {
  final w = item.width, h = item.height;
  if (w == null || h == null || w <= 0 || h <= 0) return l10n.creationAuto;
  final divisor = w.gcd(h);
  return '${w ~/ divisor}:${h ~/ divisor}';
}

class _ArtworkCaptureBoundary extends RepaintBoundary {
  const _ArtworkCaptureBoundary({super.key, required super.child});

  @override
  _ArtworkCaptureRenderBox createRenderObject(BuildContext context) =>
      _ArtworkCaptureRenderBox();
}

class _ArtworkCaptureRenderBox extends RenderRepaintBoundary {
  Future<ui.Image> capture(Rect area, double pixelRatio) {
    final paintedLayer = layer;
    if (paintedLayer is! OffsetLayer) {
      throw StateError('Artwork is not painted yet');
    }
    return paintedLayer.toImage(area, pixelRatio: pixelRatio);
  }
}

String _readRatio(GenerationBatchRow? batch) {
  if (batch == null) return 'auto';
  try {
    return MediaRequest.fromBatch(batch).aspectRatio;
  } on FormatException {
    return 'auto';
  } on TypeError {
    return 'auto';
  }
}

class _EditPanelIn extends StatelessWidget {
  const _EditPanelIn({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final duration = handoffDuration(context, 320);
    if (duration == Duration.zero) return child;
    return child
        .animate()
        .fadeIn(duration: duration, curve: handoffCurve)
        .moveX(begin: 40, end: 0, duration: duration, curve: handoffCurve);
  }
}

class CreationDragOut extends StatelessWidget {
  const CreationDragOut({
    super.key,
    required this.item,
    required this.enabled,
    required this.canDrag,
    required this.child,
  });

  final GenerationItemRow item;
  final bool enabled;
  final ValueGetter<bool> canDrag;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return drag.DragItemWidget(
      allowedOperations: () => [drag.DropOperation.copy],
      dragItemProvider: (_) async {
        final path = SandboxPathResolver.resolveForIo(item.path);
        if (path == null || !await File(path).exists()) return null;
        return drag.DragItem(suggestedName: p.basename(path))
          ..add(drag.Formats.fileUri(Uri.file(path)));
      },
      child: drag.DraggableWidget(
        isLocationDraggable: (_) => canDrag(),
        child: child,
      ),
    );
  }
}

class _CreationEditForm extends StatefulWidget {
  const _CreationEditForm({
    super.key,
    required this.media,
    required this.item,
    required this.model,
    required this.desktop,
    required this.focus,
    required this.onSubmitted,
    this.onClose,
  });

  final MediaCreationController media;
  final GenerationItemRow item;
  final MediaModelChoice model;
  final bool desktop;
  final FocusNode focus;
  final ValueChanged<String> onSubmitted;
  final VoidCallback? onClose;

  @override
  State<_CreationEditForm> createState() => _CreationEditFormState();
}

class _CreationEditFormState extends State<_CreationEditForm> {
  final _prompt = TextEditingController();
  String? _ratio;
  bool _busy = false;

  @override
  void dispose() {
    _prompt.dispose();
    super.dispose();
  }

  Future<void> _send(String ratio) async {
    setState(() => _busy = true);
    try {
      final ticket = await widget.media.editItem(
        widget.item,
        widget.model,
        prompt: _prompt.text,
        ratio: ratio,
      );
      if (mounted && ticket != null) widget.onSubmitted(ticket.batchId);
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          type: NotificationType.error,
          message: AppLocalizations.of(context)!.creationActionFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final item = widget.item;
    final batch = widget.media.batch(item.batchId);
    final supported = widget.model.capabilities.aspectRatios;
    final width = item.width;
    final height = item.height;
    final sourceRatio =
        width != null && height != null && width > 0 && height > 0
        ? supported.where((ratio) {
            final parts = ratio.split(':');
            if (parts.length != 2) return false;
            final w = double.tryParse(parts.first);
            final h = double.tryParse(parts.last);
            return w != null &&
                h != null &&
                h > 0 &&
                (width / height - w / h).abs() < .01;
          }).firstOrNull
        : _readRatio(batch);
    final same = sourceRatio != 'auto' && supported.contains(sourceRatio)
        ? sourceRatio
        : null;
    final initial =
        same ?? (supported.contains('auto') ? 'auto' : supported.first);
    final options = [
      initial,
      ...supported
          .where((value) => value != initial && value != 'auto')
          .take(4),
    ];
    final selected = options.contains(_ratio) ? _ratio! : initial;
    const colors = ColorScheme.dark(
      surface: Color(0xff1c1c1e),
      primary: Colors.white,
      onSurface: Colors.white,
      onSurfaceVariant: Colors.white70,
    );
    return Theme(
      data: Theme.of(context).copyWith(colorScheme: colors),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.desktop)
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.creationEditImage,
                    style: const TextStyle(color: Colors.white, fontSize: 17),
                  ),
                ),
                IosIconButton(
                  icon: Lucide.X,
                  onTap: widget.onClose,
                  color: Colors.white,
                ),
              ],
            ),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: SizedBox.square(
                  dimension: 52,
                  child: CreationMediaCover(item),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.creationEditReference,
                      style: TextStyle(
                        color: widget.desktop ? Colors.white : colors.onSurface,
                      ),
                    ),
                    Text(
                      widget.model.spec.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: widget.desktop
                            ? Colors.white54
                            : colors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            l10n.creationEditPrompt,
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 6),
          PlainTextInput(
            controller: _prompt,
            focusNode: widget.focus,
            minLines: 4,
            maxLines: 5,
            onChanged: (_) => setState(() {}),
            placeholder: l10n.creationEditPromptExample,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            placeholderStyle: const TextStyle(color: Colors.white38),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 12),
          SlidingSegmentedTabs(
            backgroundColor: Colors.white.withValues(alpha: .08),
            selectedColor: const Color(0xfff5f5f5),
            selectedForegroundColor: const Color(0xff111111),
            foregroundColor: Colors.white70,
            expand: true,

            index: options.indexOf(selected),
            tabs: [
              for (final value in options)
                SegmentedTab(
                  label: value == same
                      ? l10n.creationEditOriginalRatio
                      : value == 'auto'
                      ? l10n.creationAuto
                      : value,
                ),
            ],
            onChanged: (index) => setState(() => _ratio = options[index]),
          ),
          const SizedBox(height: 9),
          Text(
            l10n.creationEditHelp,
            style: TextStyle(
              color: widget.desktop ? Colors.white54 : colors.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 16),
          CreationAction(
            tone: CreationActionTone.primary,
            fill: Colors.white,
            foreground: Colors.black,
            minHeight: 44,
            onPressed: _busy || _prompt.text.trim().isEmpty
                ? null
                : () => _send(selected),
            icon: const Icon(LucideIcons.sparkles, size: 16),
            child: Text(l10n.creationEditNewGroup),
          ),
        ],
      ),
    );
  }
}

Future<void> showCreationArtworkMenu(
  BuildContext context,
  GenerationItemRow item, {
  required bool desktop,
  String? draftTopicId,
  List<GenerationItemRow>? gallery,
  OpenCreationTopic? onOpenTopic,
  Rect? anchor,
}) {
  final media = context.read<MediaCreationController>();
  return _showArtworkMenu(
    context,
    _artworkActions(
      context,
      media,
      item,
      desktop: desktop,
      draftTopicId: draftTopicId,
      includePrimary: true,
      onEdit: () => showCreationLightbox(
        context,
        item,
        desktop: desktop,
        gallery: gallery,
        draftTopicId: draftTopicId,
        onOpenTopic: onOpenTopic,
        startEditing: true,
      ),
      onDelete: () => _deleteArtwork(context, media, item),
    ),
    desktop: desktop,
    title: media.batch(item.batchId)?.prompt,
    anchor: anchor,
  );
}

Future<void> _showArtworkMenu(
  BuildContext context,
  List<ActionSheetItem> items, {
  required bool desktop,
  String? title,
  Rect? anchor,
}) {
  if (!desktop) {
    return showCreationActions(
      context,
      title: title,
      items: items,
      darkSheet: ModalRoute.of(context)?.opaque == false,
    );
  }
  return showCreationMenu(
    context,
    globalAnchor: anchor,
    items: [
      for (final item in items)
        DesktopContextMenuItem(
          icon: item.icon,
          label: item.label,
          onTap: item.onTap,
          danger: item.destructive,
        ),
    ],
  );
}

List<ActionSheetItem> _artworkActions(
  BuildContext context,
  MediaCreationController media,
  GenerationItemRow item, {
  required bool desktop,
  required bool includePrimary,
  required String? draftTopicId,
  required VoidCallback onEdit,
  required VoidCallback onDelete,
  VoidCallback? onSendToChat,
  VoidCallback? onUseAsReference,
}) {
  final l10n = AppLocalizations.of(context)!;
  final image = item.mode == MediaMode.image;
  return [
    if (includePrimary) ...[
      if (media.editingModel(item) != null)
        ActionSheetItem(
          icon: Lucide.Pencil,
          label: l10n.creationEditImage,
          onTap: onEdit,
        ),
      ActionSheetItem(
        icon: item.favorite ? LucideIcons.starOff : LucideIcons.star,
        label: item.favorite ? l10n.creationUnfavorite : l10n.creationFavorite,
        onTap: () => toggleCreationArtworkFavorite(context, media, item),
      ),
      ActionSheetItem(
        icon: Lucide.Download,
        label: image ? l10n.creationSaveImage : l10n.creationSaveVideo,
        onTap: () => saveCreationArtwork(context, item, desktop: desktop),
      ),
      ActionSheetItem(
        icon: Lucide.Share,
        label: l10n.creationShare,
        onTap: () => shareCreationArtwork(context, item),
      ),
    ],
    if (image)
      ActionSheetItem(
        icon: Lucide.Copy,
        label: l10n.creationCopyImage,
        onTap: () => _copyArtwork(context, item),
      ),
    if (media.batch(item.batchId) case final batch?)
      ActionSheetItem(
        icon: Lucide.Copy,
        label: l10n.creationCopyPrompt,
        onTap: () => _copyArtworkPrompt(context, batch.prompt),
      ),
    if (image)
      ActionSheetItem(
        icon: LucideIcons.imagePlus,
        label: l10n.creationUseReference,
        onTap:
            onUseAsReference ??
            () => addCreationReferences(context, media, draftTopicId, [
              item.path,
            ]),
      ),
    if (image)
      ActionSheetItem(
        icon: Lucide.MessageCircle,
        label: l10n.creationSendToChat,
        onTap: onSendToChat ?? () => _sendArtworkToChat(context, item),
      ),
    ActionSheetItem(
      icon: Lucide.Trash2,
      label: l10n.creationDeleteItem,
      destructive: true,
      onTap: onDelete,
    ),
  ];
}

Future<void> _copyArtworkPrompt(BuildContext context, String prompt) =>
    _runArtworkAction(context, () async {
      await Clipboard.setData(ClipboardData(text: prompt));
      if (context.mounted) {
        showAppSnackBar(
          context,
          type: NotificationType.success,
          message: AppLocalizations.of(context)!.creationOptionCopied,
        );
      }
    });

Future<void> _runArtworkAction(
  BuildContext context,
  Future<void> Function() action,
) async {
  try {
    await action();
  } catch (_) {
    if (context.mounted) {
      showAppSnackBar(
        context,
        type: NotificationType.error,
        message: AppLocalizations.of(context)!.creationActionFailed,
      );
    }
  }
}

Future<void> toggleCreationArtworkFavorite(
  BuildContext context,
  MediaCreationController media,
  GenerationItemRow item,
) => _runArtworkAction(context, () async {
  final value = !(media.item(item.id)?.favorite ?? item.favorite);
  await media.setFavorite(item.id, value);
  if (context.mounted) {
    final l10n = AppLocalizations.of(context)!;
    showAppSnackBar(
      context,
      type: NotificationType.success,
      message: value ? l10n.creationFavorited : l10n.creationUnfavorited,
    );
  }
});

String _filePath(GenerationItemRow item) =>
    SandboxPathResolver.resolveForIo(item.path) ??
    (throw StateError('Creation file unavailable'));

Future<void> saveCreationArtwork(
  BuildContext context,
  GenerationItemRow item, {
  required bool desktop,
}) => _runArtworkAction(context, () async {
  final path = _filePath(item);
  if (desktop) {
    final target = await FilePicker.platform.saveFile(
      fileName: p.basename(path),
    );
    if (target == null) return;
    if (!p.equals(path, target)) await File(path).copy(target);
  } else {
    await _saveArtworkToGallery(path, image: item.mode == MediaMode.image);
  }
  if (context.mounted) {
    showAppSnackBar(
      context,
      type: NotificationType.success,
      message: AppLocalizations.of(context)!.creationOptionSaved,
    );
  }
});

Future<void> _saveArtworkToGallery(String path, {required bool image}) async {
  if (defaultTargetPlatform == TargetPlatform.iOS && image) {
    if (await NativeFileSave.saveImageToGallery(sourcePath: path)) return;
  } else {
    final result = await ImageGallerySaverPlus.saveFile(path);
    if (result is Map && result['isSuccess'] == true) return;
  }
  throw StateError('Could not save creation');
}

Future<void> _copyArtwork(BuildContext context, GenerationItemRow item) =>
    _runArtworkAction(context, () async {
      final clipboard = SystemClipboard.instance;
      if (clipboard == null) throw StateError('Image clipboard unavailable');
      final bytes = await File(_filePath(item)).readAsBytes();
      final format = switch (item.mime) {
        'image/jpeg' => Formats.jpeg,
        'image/webp' => Formats.webp,
        'image/gif' => Formats.gif,
        _ => Formats.png,
      };
      await clipboard.write([DataWriterItem()..add(format(bytes))]);
      if (context.mounted) {
        showAppSnackBar(
          context,
          type: NotificationType.success,
          message: AppLocalizations.of(context)!.creationOptionCopied,
        );
      }
    });

Future<void> shareCreationArtwork(
  BuildContext context,
  GenerationItemRow item,
) => shareCreationArtworks(context, [item]);

Future<void> shareCreationArtworks(
  BuildContext context,
  Iterable<GenerationItemRow> items,
) => _runArtworkAction(context, () async {
  final box = context.findRenderObject() as RenderBox?;
  await SharePlus.instance.share(
    ShareParams(
      files: [
        for (final item in items) XFile(_filePath(item), mimeType: item.mime),
      ],
      sharePositionOrigin: box == null
          ? null
          : box.localToGlobal(Offset.zero) & box.size,
    ),
  );
});

Future<bool> _deleteArtwork(
  BuildContext context,
  MediaCreationController media,
  GenerationItemRow item,
) async {
  final l10n = AppLocalizations.of(context)!;
  final yes = await showCreationDialog<bool>(
    context,
    maxWidth: 380,
    child: Builder(
      builder: (dialog) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.creationDeleteItem,
              style: Theme.of(dialog).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(l10n.creationDeleteItemBody),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CreationAction(
                  onPressed: () => Navigator.of(dialog).pop(false),
                  child: Text(
                    MaterialLocalizations.of(dialog).cancelButtonLabel,
                  ),
                ),
                CreationAction(
                  onPressed: () => Navigator.of(dialog).pop(true),
                  child: Text(l10n.chatHistoryPageDelete),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  if (yes != true || !context.mounted) return false;
  var success = false;
  await _runArtworkAction(context, () async {
    await media.deleteItem(item);
    success = true;
  });
  return success;
}

void _sendArtworkToChat(BuildContext context, GenerationItemRow item) {
  final file = SandboxPathResolver.resolveForIo(item.path);
  if (file != null) {
    ChatActionBus.instance.fireNavigation(PrefillChatImage(file));
  } else {
    showAppSnackBar(
      context,
      type: NotificationType.error,
      message: AppLocalizations.of(context)!.creationActionFailed,
    );
  }
}

class CreationFileImage extends StatelessWidget {
  const CreationFileImage(
    this.path, {
    super.key,
    this.fit = BoxFit.cover,
    this.cacheWidth,
    this.fill = true,
    this.fadeOnCacheHit = false,
    this.viewer = false,
    this.zoomed = false,
  });

  final String path;
  final BoxFit fit;
  final bool fill;
  final bool fadeOnCacheHit;
  final bool viewer, zoomed;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    final file = SandboxPathResolver.resolveForIo(path);
    const placeholder = Center(child: Icon(Lucide.Image, size: 22));
    if (file == null) return placeholder;
    return LayoutBuilder(
      builder: (context, box) {
        final viewport = MediaQuery.sizeOf(context);
        final dpr = MediaQuery.devicePixelRatioOf(context);
        int pixels(double logical) =>
            ((logical * dpr / 32).ceil() * 32).clamp(1, 4096);
        final width = zoomed
            ? 4096
            : cacheWidth ??
                  pixels(box.hasBoundedWidth ? box.maxWidth : viewport.width);
        final height = zoomed
            ? 4096
            : cacheWidth ??
                  pixels(
                    box.hasBoundedHeight ? box.maxHeight : viewport.height,
                  );
        return Image(
          key: ValueKey(('creation-raster', file)),
          gaplessPlayback: true,
          image: SafeResizeImage.wrap(
            FileImage(File(file)),
            width: width,
            height: height,
            fit: fit == BoxFit.cover
                ? SafeResizeFit.cover
                : SafeResizeFit.contain,
            maxSourcePixels: maxCreationSourcePixels,
            maxEdge: 4096,
            maxPixels: viewer ? 12 * 1024 * 1024 : 2 * 1024 * 1024,
          ),
          frameBuilder: MediaQuery.disableAnimationsOf(context)
              ? null
              : (context, child, frame, synchronous) {
                  if (frame == null || (synchronous && !fadeOnCacheHit)) {
                    return child;
                  }
                  return child.animate().fadeIn(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                  );
                },
          fit: fit,
          width: fill ? double.infinity : null,
          height: fill ? double.infinity : null,
          errorBuilder: (_, _, _) => placeholder,
        );
      },
    );
  }
}

class CreationMediaCover extends StatelessWidget {
  const CreationMediaCover(
    this.item, {
    super.key,
    this.playOverlay = true,
    this.thumbnail = false,
    this.cacheWidth,
  });

  final GenerationItemRow item;
  final bool playOverlay;
  final bool thumbnail;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    if (item.mode == MediaMode.image) {
      final preview = item.thumbnailPath;
      if (thumbnail || preview == null) {
        return CreationFileImage(preview ?? item.path, cacheWidth: cacheWidth);
      }
      final width = item.width, height = item.height;
      if (width == null || height == null) {
        return CreationFileImage(item.path, cacheWidth: cacheWidth);
      }
      return LayoutBuilder(
        builder: (context, box) {
          final dpr = MediaQuery.devicePixelRatioOf(context);
          final longestEdge = math.max(width, height);
          final canUsePreview =
              longestEdge > 0 &&
              box.hasBoundedWidth &&
              box.hasBoundedHeight &&
              (cacheWidth ?? (box.maxWidth * dpr).ceil()) <=
                  creationThumbnailEdge * width / longestEdge &&
              (cacheWidth ?? (box.maxHeight * dpr).ceil()) <=
                  creationThumbnailEdge * height / longestEdge;
          return CreationFileImage(
            canUsePreview ? preview : item.path,
            cacheWidth: cacheWidth,
          );
        },
      );
    }
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.creationVideo,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (item.thumbnailPath case final path?)
            CreationFileImage(path, cacheWidth: cacheWidth)
          else
            ColoredBox(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: playOverlay
                  ? null
                  : const Center(child: Icon(LucideIcons.video, size: 22)),
            ),
          if (thumbnail && !playOverlay && item.thumbnailPath != null)
            const PositionedDirectional(
              start: 3,
              bottom: 3,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.all(Radius.circular(3)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(2),
                  child: Icon(LucideIcons.video, size: 12, color: Colors.white),
                ),
              ),
            ),
          if (playOverlay) ...[
            Center(
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: SizedBox.square(
                    dimension: 48,
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: .36),
                      child: const Icon(
                        Lucide.Play,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (item.durationMs case final duration?)
              PositionedDirectional(
                start: 8,
                top: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    child: Text(
                      creationVideoTime(duration),
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
