import 'package:equatable/equatable.dart';

class PDFDocument extends Equatable {
  final String name;
  final String url;
  final int pageCount;
  final DateTime loadedAt;

  const PDFDocument({
    required this.name,
    required this.url,
    required this.pageCount,
    required this.loadedAt,
  });

  @override
  List<Object> get props => [name, url, pageCount, loadedAt];
}