import 'package:bookie_buddy_web/core/constants/enums/image_file_type_enum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads the type from a file name, any case', () {
    expect(ImageFileType.fromFileName('ID Proof.JPG'), ImageFileType.jpg);
    expect(ImageFileType.fromFileName('scan.back.png'), ImageFileType.png);
    expect(ImageFileType.fromFileName('README'), isNull);
  });

  test('only the upload-ready images count', () {
    for (final name in ['a.jpg', 'a.JPEG', 'a.png', 'a.gif', 'a.webp']) {
      expect(ImageFileType.isImage(name), isTrue, reason: name);
    }
    for (final name in ['a.pdf', 'a.docx', 'a.bmp', 'a']) {
      expect(ImageFileType.isImage(name), isFalse, reason: name);
    }
  });

  test('jpg and jpeg upload as image/jpeg', () {
    expect(ImageFileType.jpg.mimeSubtype, 'jpeg');
    expect(ImageFileType.extensions, ['jpg', 'jpeg', 'png', 'gif', 'webp']);
  });
}
