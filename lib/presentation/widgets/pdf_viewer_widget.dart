import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'dart:convert';
import 'dart:html' as html;
import 'dart:ui_web' as ui;
import '../../domain/entities/pdf_document.dart';
import '../../helpers/html_element_view.dart' as html_view_helper; // エイリアスを付ける

class PDFViewerWidget extends StatefulWidget {
  final PDFDocument document;

  const PDFViewerWidget({
    Key? key,
    required this.document,
  }) : super(key: key);

  @override
  State<PDFViewerWidget> createState() => _PDFViewerWidgetState();
}

class _PDFViewerWidgetState extends State<PDFViewerWidget> {
  String? _iframeElementId;

  @override
  void initState() {
    super.initState();
    _createPDFViewer();
  }

  @override
  void didUpdateWidget(PDFViewerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.document.url != widget.document.url) {
      setState(() {
        _iframeElementId = null; // いったんIDをリセット
      });
      _createPDFViewer();
    }
  }

  void _createPDFViewer() {
    _iframeElementId = 'pdf-viewer-${DateTime.now().millisecondsSinceEpoch}';
    final String viewerPath = '/pdfviewer/viewer.html';

    html_view_helper.platformViewRegistryRegisterViewFactory(
      _iframeElementId!,
      (int viewId) {
        final iframe = html.IFrameElement()
          ..src = viewerPath
          ..style.border = 'none'
          ..style.width = '100%'
          ..style.height = '100%';
        iframe.onLoad.listen((_) {
          final url = widget.document.url;
          if (url.startsWith('data:application/pdf;base64,')) {
            final pdfBase64 = url.replaceFirst('data:application/pdf;base64,', '');
            try {
              iframe.contentWindow?.postMessage({'pdfBase64': pdfBase64}, '*');
            } catch (e) {
              // Fallback: post to top window with origin
              html.window.postMessage({'pdfBase64': pdfBase64}, '*');
            }
          }
        });
        return iframe;
      },
    );
  }

  // build メソッドはクラスの直接のメンバーとしてここに配置
  @override
  Widget build(BuildContext context) {
    if (_iframeElementId == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: HtmlElementView(
        viewType: _iframeElementId!,
      ),
    );
  }
} // _PDFViewerWidgetState クラスの終了