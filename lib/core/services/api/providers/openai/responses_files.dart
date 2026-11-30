import 'package:http/http.dart' as http;

import '../../stream/stream_chunk.dart';
import '../provider_generated_files.dart';

typedef ResponsesFileReference = ({
  String containerId,
  String fileId,
  String name,
});

final _idPattern = RegExp(r'^[a-zA-Z0-9_-]{1,128}$');

ResponsesFileReference? responsesFileReference(Object? annotation) {
  if (annotation case {
    'type': 'container_file_citation',
    'container_id': final String containerId,
    'file_id': final String fileId,
  } when _idPattern.hasMatch(containerId) && _idPattern.hasMatch(fileId)) {
    final filename = (annotation as Map)['filename'];
    return (
      containerId: containerId,
      fileId: fileId,
      name: sanitizeProviderFileName(
        filename is String ? filename : '',
        fallback: fileId,
      ),
    );
  }
  return null;
}

class ResponsesGeneratedFiles {
  ResponsesGeneratedFiles(this.client, this.endpoint, this.headers);

  final http.Client client;
  final Uri endpoint;
  final Map<String, String> headers;
  final _saved = <(String, String)>{};

  Stream<GeneratedFile> download(
    Iterable<Map<String, dynamic>> output, {
    Iterable<ResponsesFileReference> liveReferences = const [],
  }) async* {
    final references = <ResponsesFileReference>[];
    for (final item in output) {
      if (item['type'] != 'message') continue;
      if (item['content'] case final List content) {
        for (final part in content.whereType<Map>()) {
          if (part['annotations'] case final List annotations) {
            references.addAll(annotations.map(responsesFileReference).nonNulls);
          }
        }
      }
    }
    references.addAll(liveReferences);
    final seen = <(String, String)>{};
    for (final reference in references) {
      final key = (reference.containerId, reference.fileId);
      if (!seen.add(key) || _saved.contains(key)) continue;
      final uri = endpoint.replace(
        pathSegments: [
          ...endpoint.pathSegments.take(endpoint.pathSegments.length - 1),
          'containers',
          reference.containerId,
          'files',
          reference.fileId,
          'content',
        ],
        query: '',
        fragment: '',
      );
      final request = http.Request('GET', uri)..followRedirects = false;
      request.headers.addAll({
        for (final entry in headers.entries)
          if (entry.key.toLowerCase() != 'content-type' &&
              entry.key.toLowerCase() != 'accept')
            entry.key: entry.value,
      });
      GeneratedFile? file;
      try {
        file = await saveGeneratedProviderFile(
          await client.send(request),
          name: reference.name,
        );
      } catch (_) {
        // A provider can still return its text and images if a file expired.
        continue;
      }
      if (file != null) {
        _saved.add(key);
        yield file;
      }
    }
  }
}
