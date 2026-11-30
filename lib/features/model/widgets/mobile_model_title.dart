import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../l10n/app_localizations.dart';
import '../../../theme/app_font_weights.dart';

class MobileModelTitle extends StatelessWidget {
  const MobileModelTitle({
    super.key,
    required this.model,
    required this.providerId,
    this.onTap,
  });

  final String? model, providerId;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      button: onTap != null,
      child: Tooltip(
        message: l10n.chatInputBarSelectModelTooltip,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      Flexible(
                        child: Text(
                          model ?? l10n.ryanNoActiveModel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: AppFontWeights.semibold,
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      if (onTap != null)
                        Icon(
                          LucideIcons.chevronDown400,
                          size: 13,
                          color: colors.onSurfaceVariant,
                        ),
                    ],
                  ),
                  if (providerId != null && providerId!.isNotEmpty)
                    Text(
                      providerId!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: colors.onSurfaceVariant.withValues(alpha: .76),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
