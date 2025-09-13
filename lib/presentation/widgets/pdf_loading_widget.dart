import 'package:flutter/material.dart';

class PDFLoadingWidget extends StatelessWidget {
  const PDFLoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('PDFを読み込み中...'),
        ],
      ),
    );
  }
}

