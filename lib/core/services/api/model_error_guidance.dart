import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

import '../../../l10n/app_localizations.dart';
import '../../models/provider_oauth.dart';
import '../media/media_request.dart';
import '../network/provider_http_exception.dart';
import 'request_timeout.dart';

final _httpStatus = RegExp(
  r'\b(?:http(?: error)?\s+|status(?: code)?[:= ]+)([45]\d\d)\b',
);

String modelErrorGuidance(Object error, AppLocalizations l10n) {
  if (error is ProviderOAuthException) {
    return switch (error.kind) {
      ProviderOAuthFailure.loginRequired ||
      ProviderOAuthFailure.denied => l10n.modelErrorLogin,
      ProviderOAuthFailure.timeout => l10n.modelErrorTimeout,
      ProviderOAuthFailure.network => l10n.modelErrorNetwork,
      ProviderOAuthFailure.quotaExceeded => l10n.modelErrorQuota,
      ProviderOAuthFailure.invalidResponse => l10n.modelErrorResponse,
      _ => l10n.modelErrorUnknown,
    };
  }

  if (error is MediaFailure) {
    return switch (error.kind) {
      MediaFailureKind.network => l10n.modelErrorNetwork,
      MediaFailureKind.rateLimited => l10n.modelErrorRate,
      MediaFailureKind.server => l10n.modelErrorServer,
      MediaFailureKind.login => l10n.modelErrorLogin,
      MediaFailureKind.paymentRequired => l10n.modelErrorQuota,
      MediaFailureKind.unavailable => l10n.modelErrorUnavailable,
      MediaFailureKind.parameters => l10n.modelErrorParameters,
      MediaFailureKind.referenceTooLarge => l10n.modelErrorAttachment,
      MediaFailureKind.download => l10n.modelErrorDownload,
      MediaFailureKind.invalidResponse => l10n.modelErrorResponse,
      MediaFailureKind.rejected => l10n.modelErrorRejected,
    };
  }

  final detail = error.toString().toLowerCase();
  final status = error is ProviderHttpException
      ? error.statusCode
      : error is DioException && error.response?.statusCode != null
      ? error.response!.statusCode
      : int.tryParse(_httpStatus.firstMatch(detail)?.group(1) ?? '');
  bool has(String pattern) => detail.contains(pattern);

  if (has('closed while receiving') ||
      has('premature end of chunked') ||
      has('incomplete chunked') ||
      has('stream disconnected') ||
      has('stream interrupted')) {
    return l10n.modelErrorDisconnected;
  }
  if (has('context_length_exceeded') ||
      has('context_window_exceeded') ||
      has('maximum context length') ||
      has('context window is too small') ||
      has('prompt is too long') ||
      has('too many input tokens')) {
    return l10n.modelErrorContext;
  }
  if (has('content_policy_violation') ||
      has('content_filter') ||
      has('prompt blocked') ||
      has('safety policy')) {
    return l10n.modelErrorRejected;
  }
  if (status == 402 ||
      has('insufficient_quota') ||
      has('insufficient balance') ||
      has('billing_hard_limit') ||
      has('credit balance')) {
    return l10n.modelErrorQuota;
  }
  if (has('model_not_found') || has('model not found')) {
    return l10n.modelErrorUnavailable;
  }
  if (status != null) {
    return switch (status) {
      401 || 403 => l10n.modelErrorLogin,
      404 || 405 || 410 => l10n.modelErrorUnavailable,
      408 || 504 => l10n.modelErrorTimeout,
      413 => l10n.modelErrorAttachment,
      429 => l10n.modelErrorRate,
      >= 500 => l10n.modelErrorServer,
      400 || 415 || 422 => l10n.modelErrorParameters,
      _ => l10n.modelErrorUnknown,
    };
  }
  if (error is RequestTimeoutException ||
      error is TimeoutException ||
      has('request_timeout') ||
      has('timed out') ||
      has('timeoutexception')) {
    return l10n.modelErrorTimeout;
  }
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return l10n.modelErrorTimeout;
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return l10n.modelErrorNetwork;
      default:
        break;
    }
  }
  if (has('invalid_api_key') || has('invalid api key') || has('unauthorized')) {
    return l10n.modelErrorLogin;
  }
  if (has('rate_limit_exceeded') || has('too many requests')) {
    return l10n.modelErrorRate;
  }
  if (error is FileSystemException || has('filesystemexception')) {
    return l10n.modelErrorAttachment;
  }
  if (error is FormatException ||
      has('invalid json') ||
      has('formatexception') ||
      has('empty response')) {
    return l10n.modelErrorResponse;
  }
  if (error is SocketException ||
      error is HandshakeException ||
      error is http.ClientException ||
      detail.startsWith('clientexception:') ||
      detail.startsWith('dioexception [connection error]') ||
      has('socketexception') ||
      has('handshakeexception') ||
      has('failed host lookup') ||
      has('network is unreachable') ||
      has('could not connect') ||
      has('connection closed before') ||
      has('connection refused') ||
      has('connection reset')) {
    return l10n.modelErrorNetwork;
  }
  return l10n.modelErrorUnknown;
}
