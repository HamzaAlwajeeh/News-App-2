import 'package:flutter/material.dart';
import 'package:news_app/views/widgets/custom_app_bar.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleWebView extends StatefulWidget {
  const ArticleWebView({super.key});

  @override
  State<ArticleWebView> createState() => _ArticleWebViewState();
}

class _ArticleWebViewState extends State<ArticleWebView> {
  late final WebViewController _controller;
  late String name;
  late String url;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      final arguments = ModalRoute.of(context)?.settings.arguments as Map?;

      name = arguments?['name'] ?? 'Unknown Author';
      url = arguments?['url'] ?? '';

      if (url.isNotEmpty && Uri.tryParse(url)?.isAbsolute == true) {
        _controller =
            WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
              ..loadRequest(Uri.parse(url));
      }

      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty || !Uri.parse(url).isAbsolute) {
      return Scaffold(
        appBar: customAppBar(newsTitle: name),
        body: const Center(child: Text('Invalid URL')),
      );
    }

    return Scaffold(
      appBar: customAppBar(newsTitle: name),
      body: WebViewWidget(controller: _controller),
    );
  }
}
