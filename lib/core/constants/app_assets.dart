abstract final class AppAssets {
  static const String logo = 'assets/photos/logo.png';

  static String? donutPicture(String pictureUrl) {
    final uri = Uri.tryParse(pictureUrl);
    if (uri == null || uri.pathSegments.isEmpty) return null;

    final fileName = Uri.decodeComponent(uri.pathSegments.last);
    if (fileName == '1791960313881_gingerbread_spice.png') return null;

    return 'assets/photos/$fileName';
  }
}
