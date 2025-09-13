import '../../domain/entities/pdf_document.dart';

class PDFDocumentModel extends PDFDocument {
  final String? thumbnailUrl;
  const PDFDocumentModel({
    required String name,
    required String url,
    required int pageCount,
    required DateTime loadedAt,
    this.thumbnailUrl,
  }) : super(
    name: name,
    url: url,
    pageCount: pageCount,
    loadedAt: loadedAt,
  );

  factory PDFDocumentModel.fromJson(Map<String, dynamic> json) {
    return PDFDocumentModel(
      name: json['name'],
      url: json['url'],
      pageCount: json['pageCount'],
      loadedAt: DateTime.parse(json['loadedAt']),
      thumbnailUrl: json['thumbnailUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
      'pageCount': pageCount,
      'loadedAt': loadedAt.toIso8601String(),
      'thumbnailUrl': thumbnailUrl,
    };
  }
}