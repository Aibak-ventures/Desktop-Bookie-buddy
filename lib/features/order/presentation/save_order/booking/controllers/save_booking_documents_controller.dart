import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:material_ui/material_ui.dart';

/// Documents attached to the booking (ID proofs…), at most [maxCount].
///
/// Values = the attached documents: new files carry their bytes, saved ones
/// (edit) only their URL in `path`.
class SaveBookingDocumentsController extends ChangeNotifier
    implements OrderFormSection<List<DocumentFileEntity>> {
  static const maxCount = 4;

  var _documents = <DocumentFileEntity>[];

  List<DocumentFileEntity> get documents => List.unmodifiable(_documents);

  bool get isFull => _documents.length >= maxCount;

  int get remaining => maxCount - _documents.length;

  @override
  List<DocumentFileEntity> get values => documents;

  /// Files picked in this session (to upload).
  List<DocumentFileEntity> get newFiles =>
      _documents.where((d) => d.bytes != null).toList();

  /// Adds [files] up to [maxCount]; returns a message when some didn't fit.
  String? add(List<DocumentFileEntity> files) {
    final free = remaining;
    if (free <= 0) return 'Maximum $maxCount documents allowed';
    _documents = [..._documents, ...files.take(free)];
    notifyListeners();
    if (files.length <= free) return null;
    return 'Only $free document(s) added. Maximum $maxCount documents allowed.';
  }

  void remove(DocumentFileEntity document) {
    _documents = [..._documents]..remove(document);
    notifyListeners();
  }

  /// URLs of the saved documents in [before] that were removed.
  List<String> removedUrlsSince(List<DocumentFileEntity> before) {
    final kept = _documents.map((d) => d.path).toSet();
    return [
      for (final doc in before)
        if (doc.bytes == null && !kept.contains(doc.path)) doc.path,
    ];
  }

  /// Restores a saved booking's documents from their URLs.
  void prefill(List<String> urls) {
    _documents = [
      for (final url in urls)
        DocumentFileEntity(
          name: Uri.tryParse(url)?.pathSegments.lastOrNull ?? 'Document',
          path: url,
        ),
    ];
    notifyListeners();
  }

  /// Documents are optional.
  @override
  List<OrderFieldError> validate() => const [];
}
