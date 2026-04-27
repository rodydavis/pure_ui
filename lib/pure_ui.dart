// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Built-in types and core primitives for a Flutter application.
///
/// This library exposes the lowest-level services that Flutter frameworks use
/// to bootstrap applications, such as classes for driving the input, graphics
/// text, layout, and rendering subsystems.
///
/// It provides a pure Dart implementation of Canvas API compatible with dart:ui
/// for non-Flutter environments, and falls back to dart:ui when available.
export 'src/native/pure_ui_native.dart' if (dart.library.js_interop) 'src/web/pure_ui_web.dart';
