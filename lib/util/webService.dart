import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebService extends StatefulWidget {
  final String url;
  const WebService({Key? key,required this.url}) : super(key: key);

  @override
  State<WebService> createState() => _WebServiceState();
}

class _WebServiceState extends State<WebService> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: WebView(
          initialUrl: widget.url.toString(),
          javascriptMode: JavascriptMode.unrestricted,
          onWebViewCreated:
              (WebViewController webViewController) {},
        ),
      ),
    );
  }
}
