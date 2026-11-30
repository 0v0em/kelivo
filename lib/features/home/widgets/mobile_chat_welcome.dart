import 'package:flutter/material.dart';

import '../../../core/app_brand.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../theme/app_font_weights.dart';

class MobileChatWelcome extends StatelessWidget {
  const MobileChatWelcome({
    super.key,
    required this.temporary,
    required this.topInset,
    required this.bottomInset,
    this.footer,
  });

  final bool temporary;
  final double topInset;
  final double bottomInset;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.fromLTRB(26, topInset, 26, bottomInset),
      child: Align(
        alignment: const Alignment(0, -.16),
        child: SingleChildScrollView(
          primary: false,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (temporary)
                  Icon(Lucide.HatGlasses, color: colors.onSurface, size: 42)
                else
                  ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      colors.onSurface,
                      BlendMode.srcIn,
                    ),
                    child: ColorFiltered(
                      // Use the dark artwork as an alpha mask over the chat background.
                      colorFilter: const ColorFilter.matrix([
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        0,
                        -0.2126,
                        -0.7152,
                        -0.0722,
                        0,
                        255,
                      ]),
                      child: Image.asset(
                        AppBrand.iconAsset,
                        width: 84,
                        height: 84,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                const SizedBox(height: 7),
                Text(
                  temporary ? l10n.temporaryChatTitle : l10n.ryanWelcomeTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.onSurface,
                    fontWeight: AppFontWeights.semibold,
                    letterSpacing: -.25,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  temporary
                      ? l10n.temporaryChatEmptyMessage
                      : l10n.ryanWelcomeHint,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                if (footer case final action?) ...[
                  const SizedBox(height: 14),
                  action,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MobileChatShortcuts extends StatelessWidget {
  const MobileChatShortcuts({
    super.key,
    required this.onOpenCreation,
    required this.onOpenProviders,
  });

  final VoidCallback? onOpenCreation;
  final VoidCallback onOpenProviders;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    Widget shortcut(IconData icon, String label, VoidCallback onTap) {
      return IosCardPress(
        borderRadius: BorderRadius.circular(28),
        baseColor: colors.surfaceContainerLow,
        border: Border.all(color: colors.outlineVariant.withValues(alpha: .6)),
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Icon(icon, size: 18, color: colors.onSurface),
            Text(label, style: theme.textTheme.labelLarge),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 8,
        children: [
          if (onOpenCreation case final open?)
            shortcut(Lucide.Sparkles, l10n.ryanCreationWorkbench, open),
          shortcut(Lucide.Boxes, l10n.settingsPageProviders, onOpenProviders),
        ],
      ),
    );
  }
}
