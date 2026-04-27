// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: uri_does_not_exist, undefined_identifier, invalid_assignment, type_test_with_non_type, unused_import

import 'dart:ui' as ui;
import 'dart:typed_data';
import 'dart:async';

export 'dart:ui';

/// Registry for font files used in pure Dart text rendering.
/// 
/// Note: On web, this wraps the native [ui.loadFontFromList] function.
class FontLoader {
  static void load(
    String family,
    Uint8List bytes, {
    ui.FontWeight weight = ui.FontWeight.normal,
    ui.FontStyle style = ui.FontStyle.normal,
  }) {
    ui.loadFontFromList(bytes, fontFamily: family);
  }
}

/// Helper function to create an Image from pixel data for testing.
/// 
/// Note: On web, this function uses [ui.decodeImageFromPixels] to create
/// an image from raw pixel data asynchronously.
FutureOr<ui.Image> createPureDartImage(Uint8List pixels, int width, int height) {
  final Completer<ui.Image> completer = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    pixels,
    width,
    height,
    ui.PixelFormat.rgba8888,
    (ui.Image image) {
      completer.complete(image);
    },
  );
  return completer.future;
}

/// Helper function to export a canvas to a file.
/// 
/// Note: On web, this function currently throws an [UnimplementedError] because
/// dart:io is not available.
Future<void> exportImage({
  required dynamic canvasFunction,
  required ui.Size size,
  required dynamic exportFile,
  ui.ImageByteFormat imageByteFormat = ui.ImageByteFormat.png,
}) async {
  throw UnimplementedError('exportImage is not supported on web fallback yet');
}
