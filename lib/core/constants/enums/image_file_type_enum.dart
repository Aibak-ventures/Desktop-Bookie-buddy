/// The image files the app accepts for upload, by file-name extension.
/// Each is sent with its own image content type; BMP is left out (it would
/// be sent as an unknown type).
enum ImageFileType {
  jpg('jpg', 'jpeg'),
  jpeg('jpeg', 'jpeg'),
  png('png', 'png'),
  gif('gif', 'gif'),
  webp('webp', 'webp');

  const ImageFileType(this.extension, this.mimeSubtype);

  /// The file-name extension, lowercase, without the dot.
  final String extension;

  /// The `image/<subtype>` content type it's uploaded as.
  final String mimeSubtype;

  /// Every extension, e.g. for a file picker's filter.
  static List<String> get extensions => [for (final t in values) t.extension];

  /// [fileName]'s type, or `null` when it isn't one of these images.
  static ImageFileType? fromFileName(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot < 0) return null;
    final extension = fileName.substring(dot + 1).toLowerCase();
    for (final type in values) {
      if (type.extension == extension) return type;
    }
    return null;
  }

  /// Whether [fileName] is one of these images.
  static bool isImage(String fileName) => fromFileName(fileName) != null;
}
