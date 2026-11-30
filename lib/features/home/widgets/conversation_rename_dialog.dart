import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/services/chat/chat_service.dart';
import '../../../l10n/app_localizations.dart';

Future<void> showConversationRenameDialog(
  BuildContext context,
  String conversationId,
) async {
  final chat = context.read<ChatService>();
  final title = chat.getConversation(conversationId)?.title;
  if (title == null) return;

  final l10n = AppLocalizations.of(context)!;
  var draft = title;
  final name = await showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.sideDrawerMenuRename),
      content: TextFormField(
        initialValue: title,
        autofocus: true,
        decoration: InputDecoration(hintText: l10n.sideDrawerRenameHint),
        onChanged: (value) => draft = value,
        onFieldSubmitted: (value) => Navigator.of(dialogContext).pop(value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(l10n.sideDrawerCancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(draft),
          child: Text(l10n.sideDrawerOK),
        ),
      ],
    ),
  );
  final trimmed = name?.trim();
  if (context.mounted && trimmed != null && trimmed.isNotEmpty) {
    await chat.renameConversation(conversationId, trimmed);
  }
}
