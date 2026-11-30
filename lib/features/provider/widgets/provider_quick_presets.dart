import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/providers/settings_provider.dart';
import '../../../l10n/app_localizations.dart';

class ProviderQuickPresets extends StatelessWidget {
  const ProviderQuickPresets({
    super.key,
    required this.onSelect,
    required this.showOllamaHint,
  });

  final ValueChanged<ProviderConfig> onSelect;
  final bool showOllamaHint;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.providerPresetsQuickFill, style: text.titleSmall),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              FilledButton.tonalIcon(
                icon: const Icon(LucideIcons.cloud600, size: 18),
                label: Text(l10n.providerPresetBailian),
                onPressed: () => onSelect(
                  ProviderConfig.defaultsFor(
                    'Aliyun',
                    displayName: l10n.providerPresetBailian,
                  ),
                ),
              ),
              FilledButton.tonalIcon(
                icon: const Icon(LucideIcons.monitor600, size: 18),
                label: const Text('Ollama'),
                onPressed: () => onSelect(ProviderConfig.defaultsFor('Ollama')),
              ),
            ],
          ),
          if (showOllamaHint)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(l10n.providerPresetOllamaHint, style: text.bodySmall),
            ),
        ],
      ),
    );
  }
}
