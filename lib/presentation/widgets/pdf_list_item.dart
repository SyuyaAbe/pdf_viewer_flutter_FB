import 'package:flutter/material.dart';

class PDFListItem extends StatelessWidget {
  final String name;
  final String? thumbnailUrl;
  final VoidCallback onOpen;

  const PDFListItem({Key? key, required this.name, this.thumbnailUrl, required this.onOpen}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onOpen,
      child: ListTile(
        leading: thumbnailUrl != null
            ? Image.network(thumbnailUrl!, width: 72, height: 96, fit: BoxFit.cover)
            : Container(width: 72, height: 96, color: Colors.grey[200], child: const Icon(Icons.picture_as_pdf)),
        title: Text(name),
      ),
    );
  }
}
