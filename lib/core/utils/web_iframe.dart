import 'package:flutter/material.dart';
import 'web_iframe_stub.dart'
    if (dart.library.html) 'web_iframe_web.dart';

void initWebIframe(String url) {
  registerWebIframe(url);
}

Widget getWebIframe(String url) {
  return getWebIframeWidget(url);
}
