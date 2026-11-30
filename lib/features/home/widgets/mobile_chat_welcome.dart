import 'package:flutter/material.dart';

import '../../../core/app_brand.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../l10n/app_localizations.dart';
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
                  SizedBox.square(
                    dimension: 84,
                    child: Center(
                      child: Icon(
                        Lucide.HatGlasses,
                        color: colors.onSurface,
                        size: 42,
                      ),
                    ),
                  )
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
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    for (final (hint, visible) in [
                      (l10n.ryanWelcomeHint, !temporary),
                      (l10n.temporaryChatEmptyMessage, temporary),
                    ])
                      Visibility(
                        visible: visible,
                        maintainState: true,
                        maintainAnimation: true,
                        maintainSize: true,
                        child: Text(
                          hint,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                      ),
                  ],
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
