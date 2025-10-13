import 'package:flutter/material.dart';

class PDFWelcomeWidget extends StatelessWidget {
  final VoidCallback onLoadFile;

  const PDFWelcomeWidget({
    Key? key,
    required this.onLoadFile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.picture_as_pdf,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'PDF Viewer',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'PDFファイルを選択するか、URLを入力してPDFを表示できます',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onLoadFile,
                icon: const Icon(Icons.file_upload),
                label: const Text('ファイルを選択'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
            // URL loading removed - only file upload remains
          ],
        ),
      ),
    );
  }
}
