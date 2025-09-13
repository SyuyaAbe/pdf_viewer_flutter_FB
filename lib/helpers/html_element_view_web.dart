// lib/helpers/html_element_view_web.dart
// This file is only used on web via conditional exports. The analyzer may still run
// in non-web contexts and complain about `ui.platformViewRegistry`, so silence
// that specific warning for the whole file.
// ignore_for_file: undefined_prefixed_name

import 'dart:html' as html;
import 'dart:ui_web' as ui; // use dart:ui for platformViewRegistry on web

/// Register view factory for web. This calls `ui.platformViewRegistry.registerViewFactory`.
void platformViewRegistryRegisterViewFactory(String viewTypeId, Object Function(int) viewFactory) {
  // On web, `ui.platformViewRegistry` is available and exposes `registerViewFactory`.
  ui.platformViewRegistry.registerViewFactory(viewTypeId, (int viewId) => viewFactory(viewId));
}