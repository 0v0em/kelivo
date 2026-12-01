import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:path/path.dart' as p;

const _maxFontBytes = 32 * 1024 * 1024;

/// Reads one font from a ZIP without extracting the other entries or using
/// their filenames as filesystem paths.
({Uint8List bytes, String extension}) readFontArchive(String path) {
  if (File(path).lengthSync() > _maxFontBytes) {
    throw const FormatException('Font archive exceeds 32 MB');
  }
  final input = InputFileStream(path);
  try {
    final fonts = ZipDecoder().decodeStream(input).where((entry) {
      return entry.isFile &&
          !entry.isSymbolicLink &&
          !entry.name.startsWith('__MACOSX/') &&
          const {
            '.ttf',
            '.otf',
            '.ttc',
          }.contains(p.extension(entry.name).toLowerCase());
    }).toList();
    if (fonts.length != 1 || fonts.single.size > _maxFontBytes) {
      throw const FormatException('Expected one font of at most 32 MB');
    }
    final font = fonts.single;
    final output = _FontOutput();
    font.writeContent(output);
    return (
      bytes: output.getBytes(),
      extension: p.extension(font.name).toLowerCase(),
    );
  } finally {
    input.closeSync();
  }
}

class _FontOutput extends OutputMemoryStream {
  void _check(int count) {
    if (length + count > _maxFontBytes) {
      throw const FormatException('Extracted font exceeds 32 MB');
    }
  }

  @override
  void writeByte(int value) {
    _check(1);
    super.writeByte(value);
  }

  @override
  void writeBytes(List<int> bytes, {int? length}) {
    _check(length ?? bytes.length);
    super.writeBytes(bytes, length: length);
  }

  @override
  void writeStream(InputStream stream) {
    _check(stream.length);
    super.writeStream(stream);
  }

  @override
  void writeBackReference(int distance, int count) {
    _check(count);
    super.writeBackReference(distance, count);
  }
}
