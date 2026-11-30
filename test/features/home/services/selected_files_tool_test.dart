import 'dart:async';
import 'dart:convert';

import 'package:Kelivo/core/models/chat_input_data.dart';
import 'package:Kelivo/core/services/chat/document_text_extractor.dart';
import 'package:Kelivo/features/home/services/selected_files_tool.dart';
import 'package:flutter_test/flutter_test.dart';

class _BlockedRead extends DocumentExtractionCache {
  final reply = Completer<DocumentText>();
  var calls = 0;

  @override
  Future<DocumentText> read(
    DocumentAttachment file, {
    int textLimitBytes = 100,
  }) {
    calls++;
    return reply.future;
  }
}

void main() {
  test(
    'selected file reads reject paths and honor revocation during read',
    () async {
      const attachment = DocumentAttachment(
        path: '/user/selected.txt',
        fileName: 'selected.txt',
        mime: 'text/plain',
      );
      final cache = _BlockedRead();
      final tool = SelectedFilesTool('current-message', [attachment], cache);
      expect(tool.contains('previous-message', attachment), isFalse);
      expect(jsonEncode(tool.definition), isNot(contains(attachment.path)));
      expect(tool.attachmentNotice, isNot(contains(attachment.path)));
      var allowed = true;
      Future<String> read(Map<String, dynamic> arguments) =>
          tool.read(arguments, textLimitBytes: 100, isAllowed: () => allowed);
      for (final args in [
        {'file_id': '/user/selected.txt'},
        {'file_id': 'file_2'},
        {'file_id': 'file_1', 'path': '/outside.txt'},
      ]) {
        expect(await read(args), contains('error'));
      }
      expect(cache.calls, 0);
      final pending = read({'file_id': 'file_1'});
      expect(cache.calls, 1);
      allowed = false;
      cache.reply.complete(const DocumentText('private text', count: 12));
      expect(await pending, isNot(contains('private text')));
      expect(await read({'file_id': 'file_1'}), contains('disabled'));
      expect(cache.calls, 1);
    },
  );
}
