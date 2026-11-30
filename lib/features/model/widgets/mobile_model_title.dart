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
    this.asCaption = false,
  });

  final String? model, providerId;
  final VoidCallback? onTap;
  final bool asCaption;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final provider = providerId;
    final providerStyle = TextStyle(
      fontSize: 11,
      color: colors.onSurfaceVariant.withValues(alpha: .76),
    );
    final providerLabel = provider == null || provider.isEmpty
        ? null
        : Text(
            provider,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: providerStyle,
          );
    final modelLine = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Flexible(
          flex: 3,
          child: Text(
            model ?? l10n.ryanNoActiveModel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: asCaption ? 12 : 16,
              fontWeight: asCaption ? null : AppFontWeights.semibold,
              color: asCaption ? colors.onSurfaceVariant : colors.onSurface,
            ),
          ),
        ),
        if (asCaption && providerLabel != null) ...[
          Text('·', style: providerStyle),
          Flexible(child: providerLabel),
        ],
        if (onTap != null)
          Icon(
            LucideIcons.chevronDown400,
            size: 13,
            color: colors.onSurfaceVariant,
          ),
      ],
    );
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
              padding: EdgeInsets.symmetric(vertical: asCaption ? 2 : 4),
              child: asCaption || providerLabel == null
                  ? modelLine
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [modelLine, providerLabel],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
