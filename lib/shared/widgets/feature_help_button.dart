import 'package:flutter/material.dart';

import '../../core/app_brand.dart';
import '../../icons/lucide_adapter.dart';
import '../../l10n/app_localizations.dart';
import 'ios_tactile.dart';

class FeatureHelpButton extends StatefulWidget {
  const FeatureHelpButton({super.key, required this.message});

  final String message;

  @override
  State<FeatureHelpButton> createState() => _FeatureHelpButtonState();
}

class _FeatureHelpButtonState extends State<FeatureHelpButton> {
  final _tooltipKey = GlobalKey<TooltipState>();

  @override
  Widget build(BuildContext context) {
    if (AppBrand.isVio) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Tooltip(
      key: _tooltipKey,
      message: widget.message,
      triggerMode: TooltipTriggerMode.manual,
      constraints: const BoxConstraints(maxWidth: 280),
      showDuration: const Duration(seconds: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: IosIconButton(
        icon: Lucide.CircleAlert,
        size: 15,
        minSize: 32,
        color: colors.onSurfaceVariant,
        semanticLabel: l10n.featureHelpAction,
        onTap: () => _tooltipKey.currentState?.ensureTooltipVisible(),
      ),
    );
  }
}
