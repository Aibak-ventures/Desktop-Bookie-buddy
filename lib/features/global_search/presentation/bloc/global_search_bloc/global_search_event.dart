part of 'global_search_bloc.dart';

@freezed
abstract class GlobalSearchEvent with _$GlobalSearchEvent {
  /// [isRefresh] repeats a search quietly: loaded results stay on screen
  /// meanwhile, and also if it fails.
  const factory GlobalSearchEvent.search(
    String query, {
    String? startDate,
    String? endDate,
    @Default(false) bool isRefresh,
  }) = _Search;

  const factory GlobalSearchEvent.loadNextSearchResults(
    String query, {
    String? startDate,
    String? endDate,
  }) = _LoadNextSearchResults;
  const factory GlobalSearchEvent.bookingChanged(BookingChange change) =
      _BookingChanged;
  const factory GlobalSearchEvent.reset() = _Reset;
}
