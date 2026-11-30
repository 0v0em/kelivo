import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

import '../../../../utils/app_directories.dart';
import '../../../../utils/sandbox_path_resolver.dart';
import '../../../../utils/upload_dedupe.dart';
import '../../../utils/multimodal_input_utils.dart';
import '../stream/stream_chunk.dart';

final generatedProviderFileSizeLimit = (Platform.isIOS || Platform.isAndroid)
    ? 200 * 1024 * 1024
    : 500 * 1024 * 1024;

/// Windows refuses these as a file's stem whatever the extension.
final _windowsReservedStem = RegExp(
  r'^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])$',
  caseSensitive: false,
);

/// A file name safe to present to a provider and store on disk for
/// [raw], falling back to [fallback]: 1–255 characters, no directory, none
/// of `<>:"|?*\/` or control characters, no trailing dot or space, and not a
/// Windows device name. A name the container chose passes through here on
/// the way to disk as much as one the user chose on the way up.
String sanitizeProviderFileName(String raw, {String fallback = 'upload'}) {
  final base = raw.split(RegExp(r'[\\/]')).last;
  var cleaned = base
      .replaceAll(RegExp(r'[<>:"|?*\x00-\x1f]'), '_')
      .trim()
      .replaceAll(RegExp(r'[. ]+$'), '');
  if (cleaned.isEmpty) return fallback;
  final dot = cleaned.indexOf('.');
  final stem = dot < 0 ? cleaned : cleaned.substring(0, dot);
  if (_windowsReservedStem.hasMatch(stem)) cleaned = '_$cleaned';
  if (cleaned.length <= 255) return cleaned;
  final lastDot = cleaned.lastIndexOf('.');
  final ext = lastDot > 0 && cleaned.length - lastDot < 255
      ? cleaned.substring(lastDot)
      : '';
  return cleaned.substring(0, 255 - ext.length) + ext;
}

/// Keep files available with the message when the provider's container expires.
Future<GeneratedFile?> saveGeneratedProviderFile(
  http.StreamedResponse response, {
  required String name,
  String? mime,
}) async {
  if (response.statusCode < 200 ||
      response.statusCode >= 300 ||
      (response.contentLength ?? 0) > generatedProviderFileSizeLimit) {
    await response.stream.listen(null).cancel();
    return null;
  }
  final reported = (mime ?? response.headers['content-type'] ?? '')
      .split(';')
      .first
      .trim()
      .toLowerCase();
  final resolvedMime = reported.startsWith('image/')
      ? reported
      : inferMediaMimeFromSource(name, fallbackMime: reported);
  final dir = await AppDirectories.getUploadDirectory();
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }
  // Written under its final name straight away and hashed on the way, so a
  // file of any size costs a bounded amount of memory. Should an identical
  // copy already be stored, this one is dropped again in its favour.
  final destination = await UploadDedupe.reserveUniqueFile(dir, name);
  var keepDestination = false;
  try {
    final digest = await _streamToFile(
      response: response,
      destination: destination,
    );
    if (digest == null) return null;
    final identical = await UploadDedupe.findIdenticalDigest(
      dir,
      digest.size,
      digest.bytes,
      name,
      exclude: destination.path,
    );
    final path = identical ?? destination.path;
    keepDestination = identical == null;
    return GeneratedFile(
      uri: SandboxPathResolver.canonicalize(path),
      name: name,
      mime: resolvedMime.isEmpty ? null : resolvedMime,
    );
  } finally {
    if (!keepDestination) await _discard(destination);
  }
}

/// Streams the response body into [destination], returning its size and
/// SHA-256, or null when the body cannot be used (a failed request or one
/// past [generatedProviderFileSizeLimit]). An empty body is a file: the Files API
/// reports `size_bytes: 0` for an empty CSV or placeholder the code wrote.
Future<({int size, List<int> bytes})?> _streamToFile({
  required http.StreamedResponse response,
  required File destination,
}) async {
  final sink = destination.openWrite();
  final hash = _DigestSink();
  final hasher = sha256.startChunkedConversion(hash);
  var size = 0;
  try {
    await for (final chunk in response.stream) {
      size += chunk.length;
      if (size > generatedProviderFileSizeLimit) return null;
      sink.add(chunk);
      hasher.add(chunk);
    }
    await sink.flush();
  } finally {
    await sink.close();
  }
  hasher.close();
  return (size: size, bytes: hash.digest!.bytes);
}

/// Receives the one digest a chunked SHA-256 conversion emits on close.
class _DigestSink implements Sink<Digest> {
  Digest? digest;

  @override
  void add(Digest data) => digest = data;

  @override
  void close() {}
}

Future<void> _discard(File file) async {
  try {
    await file.delete();
  } catch (_) {}
}

/// Removes a downloaded file no message will refer to — a turn cancelled
/// after the download completed. A file the download found already present
/// belongs to whichever message had it first and stays.
Future<void> discardGeneratedProviderFile(GeneratedFile file) async {
  final path = SandboxPathResolver.resolveForIo(file.uri);
  if (path == null || UploadDedupe.isShared(path)) return;
  await _discard(File(path));
}
