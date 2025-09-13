import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pdf_provider.dart';
import '../widgets/pdf_viewer_widget.dart';
import '../widgets/pdf_toolbar.dart';
import '../widgets/pdf_loading_widget.dart';
import '../widgets/pdf_error_widget.dart';
import '../widgets/pdf_welcome_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Viewer'),
        actions: [
          Consumer<PDFProvider>(
            builder: (context, provider, child) {
              if (provider.hasDocument) {
                return IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => provider.clearDocument(),
                  tooltip: 'PDFを閉じる',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<PDFProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const PDFLoadingWidget();
          }

          if (provider.errorMessage != null) {
            return PDFErrorWidget(
              message: provider.errorMessage!,
              onRetry: () => _showLoadOptions(context),
            );
          }

          if (provider.hasDocument) {
            return Column(
              children: [
                PDFToolbar(document: provider.currentDocument!),
                Expanded(
                  child: PDFViewerWidget(document: provider.currentDocument!),
                ),
              ],
            );
          }

          return PDFWelcomeWidget(
            onLoadFile: () => provider.loadPDFFromFile(),
            onLoadUrl: () => _showUrlDialog(context),
          );
        },
      ),
    );
  }

  void _showLoadOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.file_upload),
              title: const Text('ファイルから読み込み'),
              onTap: () {
                Navigator.pop(context);
                context.read<PDFProvider>().loadPDFFromFile();
              },
            ),
            ListTile(
              leading: const Icon(Icons.link),
              title: const Text('URLから読み込み'),
              onTap: () {
                Navigator.pop(context);
                _showUrlDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUrlDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('PDF URLを入力'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'https://example.com/document.pdf',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.url,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('キャンセル'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                Navigator.pop(context);
                context.read<PDFProvider>().loadPDFFromUrl(controller.text);
              }
            },
            child: const Text('読み込み'),
          ),
        ],
      ),
    );
  }
}
