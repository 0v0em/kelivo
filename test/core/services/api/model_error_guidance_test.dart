import 'dart:io';

import 'package:Kelivo/core/services/api/model_error_guidance.dart';
import 'package:Kelivo/core/services/media/media_request.dart';
import 'package:Kelivo/core/services/network/provider_http_exception.dart';
import 'package:Kelivo/l10n/app_localizations_en.dart';
import 'package:Kelivo/l10n/app_localizations_zh.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

void main() {
  final l10n = AppLocalizationsEn();

  test('an incomplete streamed reply gets recovery steps without its URL', () {
    final error = HttpException(
      'Connection closed while receiving data',
      uri: Uri.parse('https://example.test/v1/chat/completions?key=private'),
    );
    final chinese = AppLocalizationsZh();
    for (final detail in [error, error.toString()]) {
      final guidance = modelErrorGuidance(detail, chinese);
      expect(guidance, chinese.modelErrorDisconnected);
      expect(guidance, contains('接着回答'));
      expect(guidance, isNot(contains('private')));
    }
  });

  test('provider status and error markers select specific recovery steps', () {
    for (final (status, body, expected) in [
      (401, '', l10n.modelErrorLogin),
      (404, '', l10n.modelErrorUnavailable),
      (429, 'insufficient_quota', l10n.modelErrorQuota),
      (429, '', l10n.modelErrorRate),
      (400, 'context_length_exceeded', l10n.modelErrorContext),
      (503, '', l10n.modelErrorServer),
      (504, '', l10n.modelErrorTimeout),
    ]) {
      final error = ProviderHttpException(http.Response('', status), body);
      expect(modelErrorGuidance(error, l10n), expected);
      expect(modelErrorGuidance(error.toString(), l10n), expected);
    }
  });

  test('media download errors and unknown failures have safe guidance', () {
    expect(
      modelErrorGuidance(
        const MediaFailure(MediaFailureKind.download, 'raw detail'),
        l10n,
      ),
      l10n.modelErrorDownload,
    );
    expect(
      modelErrorGuidance(StateError('undocumented response'), l10n),
      l10n.modelErrorUnknown,
    );
  });

  test('network exceptions keep the same guidance when passed as text', () {
    for (final error in [
      http.ClientException('An error occurred during the request'),
      DioException.connectionError(
        requestOptions: RequestOptions(path: '/v1/chat/completions'),
        reason: 'An error occurred during the request',
      ),
    ]) {
      expect(modelErrorGuidance(error, l10n), l10n.modelErrorNetwork);
      expect(
        modelErrorGuidance(error.toString(), l10n),
        l10n.modelErrorNetwork,
      );
    }
  });
}
