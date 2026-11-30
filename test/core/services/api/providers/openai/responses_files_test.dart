import 'dart:convert';
import 'dart:io';

import 'package:Kelivo/core/models/message_part.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/core/services/api/providers/openai_responses.dart';
import 'package:Kelivo/core/services/api/stream/stream_chunk_handler.dart';
import 'package:Kelivo/utils/sandbox_path_resolver.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

class _TestPaths extends PathProviderPlatform {
  _TestPaths(this.path);

  final String path;

  @override
  Future<String?> getApplicationDocumentsPath() async => path;

  @override
  Future<String?> getApplicationSupportPath() async => path;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final stream in [true, false]) {
    test(
      'Responses keeps text, image, and a downloadable file (stream=$stream)',
      () async {
        final directory = await Directory.systemTemp.createTemp(
          'responses-files-',
        );
        final originalPaths = PathProviderPlatform.instance;
        PathProviderPlatform.instance = _TestPaths(directory.path);
        SandboxPathResolver.debugSetDirs(docsDir: directory.path);
        addTearDown(() async {
          PathProviderPlatform.instance = originalPaths;
          SandboxPathResolver.debugSetDirs();
          await directory.delete(recursive: true);
        });

        const citation = {
          'type': 'container_file_citation',
          'container_id': 'cntr_test',
          'file_id': 'cfile_report',
          'filename': '/mnt/data/report.csv',
        };
        const text = 'Here is your chart and the data.';
        const image = 'https://relay.example/chart.png';
        const output = [
          {
            'type': 'message',
            'role': 'assistant',
            'content': [
              {
                'type': 'output_text',
                'text': text,
                'annotations': [citation, citation],
              },
            ],
          },
          {'type': 'openrouter:image_generation', 'imageUrl': image},
        ];
        var downloads = 0;
        final client = MockClient((request) async {
          expect(request.headers['authorization'], 'Bearer test-key');
          if (request.method == 'GET') {
            expect(
              request.url.path,
              '/v1/containers/cntr_test/files/cfile_report/content',
            );
            expect(request.headers['accept'], isNull);
            downloads++;
            return http.Response(
              'x,y\n1,2\n',
              200,
              headers: {'content-type': 'text/csv'},
            );
          }
          expect(request.url.path, '/v1/responses');
          if (!stream) {
            return http.Response(jsonEncode({'output': output}), 200);
          }
          final events = [
            {
              'type': 'response.output_text.delta',
              'output_index': 0,
              'delta': text,
            },
            {
              'type': 'response.output_text.annotation.added',
              'annotation': citation,
            },
            {
              'type': 'response.output_item.done',
              'output_index': 1,
              'item': output[1],
            },
            {
              'type': 'response.completed',
              'response': {'output': output},
            },
          ];
          return http.Response(
            events.map((event) => 'data: ${jsonEncode(event)}\n\n').join(),
            200,
            headers: {'content-type': 'text/event-stream'},
          );
        });
        addTearDown(client.close);
        final handler = StreamChunkHandler();
        await sendOpenAIResponsesStream(
          client,
          ProviderConfig(
            id: 'fixture',
            name: 'Fixture',
            enabled: true,
            apiKey: 'test-key',
            baseUrl: 'https://relay.example/v1',
            models: ['gpt-4o'],
          ),
          'gpt-4o',
          [
            {'role': 'user', 'content': 'Make the chart and data'},
          ],
          stream: stream,
        ).forEach(handler.handle);

        expect(handler.parts.whereType<TextPart>().single.text, text);
        expect(handler.parts.whereType<ImagePart>().single.uri, image);
        final file = handler.parts.whereType<FilePart>().single;
        expect(file.name, 'report.csv');
        expect(file.mime, 'text/csv');
        expect(downloads, 1);
        expect(
          await File(SandboxPathResolver.fix(file.uri)).readAsString(),
          'x,y\n1,2\n',
        );
      },
    );
  }
}
