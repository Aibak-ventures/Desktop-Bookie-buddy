import 'package:bookie_buddy_shared/bookie_buddy_shared.dart';

/// Status of an async server-side report generation task. A generate-link
/// call returns a `task_id`, which is polled until the report is ready.
enum ReportGenerationStatus implements BackendKeyedEnum {
  pending('pending'),
  processing('processing'),
  chunking('chunking'),
  expired('expired'),
  failed('failed'),
  completed('completed');

  @override
  final String value;

  const ReportGenerationStatus(this.value);

  @override
  String get label => value;

  static ReportGenerationStatus fromJson(String? status) =>
      EnumJsonCodec.fromJson(status, values, fallback: pending);

  bool get isCompleted => this == completed;

  /// True while the report is still being generated.
  bool get isGenerating =>
      this == pending || this == processing || this == chunking;
}
