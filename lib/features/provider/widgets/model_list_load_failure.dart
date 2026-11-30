import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/services/api/retry_policy.dart';
import '../../../l10n/app_localizations.dart';

class ModelListLoadFailure extends StatelessWidget {
  const ModelListLoadFailure({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final status = httpStatusFromError(error);
    final networkFailure =
        error is http.ClientException ||
        error is SocketException ||
        error is TimeoutException ||
        error is HandshakeException;
    final message = switch (status) {
      401 || 403 => l10n.modelListAuthFailure,
      404 => l10n.modelListAddressFailure,
      429 => l10n.modelListRateFailure,
      int code when code >= 500 => l10n.modelListServerFailure,
      _ when networkFailure => l10n.modelListNetworkFailure,
      _ => l10n.modelListGenericFailure,
    };

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    networkFailure
                        ? LucideIcons.wifiOff600
                        : LucideIcons.circleAlert600,
                    color: theme.colorScheme.onSurface,
                    size: 26,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.modelListLoadFailed,
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(message, textAlign: TextAlign.center),
                  if (status != null)
                    Text('HTTP $status', style: theme.textTheme.labelSmall),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(LucideIcons.refreshCw600, size: 18),
                    label: Text(l10n.modelListRetry),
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
