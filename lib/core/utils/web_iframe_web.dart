// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:js' as js;
import 'package:flutter/material.dart';

// Set of registered view types to avoid double registration
final Set<String> _registeredViewTypes = {};

void registerWebIframe(String url) {
  final String viewType = 'pdf-iframe-${url.hashCode}';
  if (_registeredViewTypes.contains(viewType)) return;

  final registry = js.context['flutterPlatformViewRegistry'];
  if (registry != null) {
    registry.callMethod('registerViewFactory', [
      viewType,
      (int viewId) {
        final html.IFrameElement iframe = html.IFrameElement()
          ..src = 'https://docs.google.com/viewer?url=${Uri.encodeComponent(url)}&embedded=true'
          ..style.border = 'none'
          ..style.width = '100%'
          ..style.height = '100%';
        return iframe;
      }
    ]);
    _registeredViewTypes.add(viewType);
  }
}

Widget getWebIframeWidget(String url) {
  final String viewType = 'pdf-iframe-${url.hashCode}';
  return HtmlElementView(viewType: viewType);
}
