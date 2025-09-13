class AppConstants {
  static const String appName = 'PDF Viewer';
  static const String appVersion = '1.0.0';

  // PDF関連の定数
  static const List<String> supportedFileExtensions = ['pdf'];
  static const int maxFileSizeInMB = 50;

  // UI関連の定数
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
}

// core/utils/validators.dart
class Validators {
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  static bool isPDFUrl(String url) {
    return url.toLowerCase().endsWith('.pdf');
  }

  static bool isValidFileSize(int sizeInBytes) {
    const maxSizeInBytes = AppConstants.maxFileSizeInMB * 1024 * 1024;
    return sizeInBytes <= maxSizeInBytes;
  }
}