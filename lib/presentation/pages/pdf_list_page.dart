import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/pdf_provider.dart';
import '../widgets/pdf_list_item.dart';

class PDFListPage extends StatefulWidget {
  const PDFListPage({Key? key}) : super(key: key);

  @override
  State<PDFListPage> createState() => _PDFListPageState();
}

class _PDFListPageState extends State<PDFListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pdfProvider = context.read<PDFProvider>();
      pdfProvider.loadUserPDFList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final pdfProvider = context.watch<PDFProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('マイPDF'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: () => auth.signOut()),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 10, // TODO: bind actual list
                itemBuilder: (c, i) => PDFListItem(
                  name: 'サンプル.pdf $i',
                  thumbnailUrl: null,
                  onOpen: () {},
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload_file),
                label: const Text('PDFをアップロード'),
                onPressed: () async {
                  // open file picker and upload via pdfProvider.uploadPDFFromFile
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
