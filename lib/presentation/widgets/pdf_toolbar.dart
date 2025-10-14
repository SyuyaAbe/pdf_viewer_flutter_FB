import 'package:flutter/material.dart';
import '../../domain/entities/pdf_document.dart';

class PDFToolbar extends StatelessWidget {
  final PDFDocument document;

  const PDFToolbar({
    Key? key,
    required this.document,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  document.name,
                  style: Theme.of(context).textTheme.titleSmall,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '読み込み時刻: ${_formatDateTime(document.loadedAt)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          /*IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _downloadPDF(context),
            tooltip: 'ダウンロード',
          ),
          IconButton(
            icon: const Icon(Icons.fullscreen),
            onPressed: () => _toggleFullscreen(context),
            tooltip: 'フルスクリーン',
          ),*/
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.year}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.day.toString().padLeft(2, '0')} '
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  void _downloadPDF(BuildContext context) {
    // Web環境でのダウンロード処理
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ダウンロード機能は実装中です')),
    );
  }

  void _toggleFullscreen(BuildContext context) {
    // フルスクリーン切り替え処理
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('フルスクリーン機能は実装中です')),
    );
  }
}
