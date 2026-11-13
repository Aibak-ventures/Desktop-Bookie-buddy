import 'dart:developer';
import 'dart:typed_data';

import 'package:bookie_buddy_web/core/constants/enums/image_file_type_enum.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_documents_controller.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

/// "Upload documents" (copied from the old booking screen), bound to
/// [documents]: images only ([ImageFileType]) up to 10 MB each, at most
/// [SaveBookingDocumentsController.maxCount].
class SaveBookingDocumentsField extends StatelessWidget {
  const SaveBookingDocumentsField({required this.documents, super.key});

  final SaveBookingDocumentsController documents;

  static const _maxBytes = 10 * 1024 * 1024;

  Future<void> _pick(BuildContext context) async {
    if (documents.isFull) {
      context.showSnackBar(
        'Maximum ${SaveBookingDocumentsController.maxCount} documents allowed',
        isError: true,
      );
      return;
    }
    try {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ImageFileType.extensions,
      );
      final files = <DocumentFileEntity>[];
      for (final file in picked) {
        if (!ImageFileType.isImage(file.name)) {
          if (context.mounted) {
            context.showSnackBar(
              '${file.name} is not an image. Only '
              '${ImageFileType.extensions.join(', ').toUpperCase()} are allowed.',
              isError: true,
            );
          }
          continue;
        }
        final bytes = await file.readAsBytes();
        if (bytes.length > _maxBytes) {
          if (context.mounted) {
            context.showSnackBar(
              '${file.name} is too large. Max size is 10MB.',
              isError: true,
            );
          }
          continue;
        }
        // Web only: there is no file path, the bytes are uploaded.
        files.add(DocumentFileEntity(name: file.name, path: '', bytes: bytes));
      }
      if (files.isEmpty) return;
      final message = documents.add(files);
      if (message != null && context.mounted) {
        context.showSnackBar(message, isError: true);
      }
    } catch (e, stack) {
      log('Picking documents failed: $e', stackTrace: stack);
      if (context.mounted) {
        context.showSnackBar('Error selecting files', isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Upload documents',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            InkWell(
              onTap: () => _pick(context),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.purple.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.add, color: AppColors.purple, size: 18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ListenableBuilder(
          listenable: documents,
          builder: (context, _) => documents.documents.isEmpty
              ? _EmptyState(onTap: () => _pick(context))
              : Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final doc in documents.documents)
                      _Thumbnail(
                        document: doc,
                        onRemove: () => documents.remove(doc),
                      ),
                  ],
                ),
        ),
      ],
    ),
  );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          Icon(
            Icons.cloud_upload_outlined,
            color: Colors.grey.shade400,
            size: 24,
          ),
          Text(
            'Click to upload documents',
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
          ),
        ],
      ),
    ),
  );
}

/// A 70×70 preview: the image itself, or a file icon and name (a document
/// saved before uploads were limited to images); a red ✕ removes it.
class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.document, required this.onRemove});

  final DocumentFileEntity document;
  final VoidCallback onRemove;

  /// The icon of a saved non-image document (PDF, Word…).
  IconData get _fileIcon => ImageFileType.isImage(document.name)
      ? Icons.image
      : Icons.insert_drive_file;

  @override
  Widget build(BuildContext context) {
    final bytes = document.bytes;
    final brokenImage = Center(
      child: Icon(Icons.broken_image, color: Colors.grey.shade500, size: 24),
    );
    return Stack(
      clipBehavior: .none,
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: ImageFileType.isImage(document.name)
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: bytes != null
                      ? Image.memory(
                          Uint8List.fromList(bytes),
                          fit: BoxFit.cover,
                        )
                      : Image.network(
                          document.path,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => brokenImage,
                        ),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 4,
                  children: [
                    Icon(_fileIcon, color: Colors.grey.shade500, size: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        document.name,
                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
        ),
        Positioned(
          top: -4,
          right: -4,
          child: InkWell(
            onTap: onRemove,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 12),
            ),
          ),
        ),
      ],
    );
  }
}
