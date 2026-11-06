import 'dart:async';

import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/common/entities/user_entity/user_entity.dart';
import 'package:bookie_buddy_web/core/common/models/date_filter.dart';
import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_report_request_entity/booking_report_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/desktop_booking_item_entity/desktop_booking_item_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/status_counts_entity/status_counts_entity.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/bloc/all_booking_bloc/all_booking_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/helpers/booking_report_pdf_downloader.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_booking_table_header.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_booking_table_row.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_sales_table_header.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_sales_table_row.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/custom_date_filter_widget.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/mode_toggle_widget.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sale_entity/sale_entity.dart';
import 'package:bookie_buddy_web/features/sales/presentation/common/bloc/all_sales_bloc/all_sales_bloc.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AllBookingsScreen extends StatefulWidget {
  final BookingListFilter? initialStatusTab;

  /// Consulted once, in `initState`, in place of [initialStatusTab]. Lets a
  /// caller that only decides the target filter *after* this widget is
  /// constructed (e.g. the app shell reacting to a dashboard tap, where
  /// this screen is built once up front and the filter request comes later)
  /// still avoid firing the default "upcoming" load on first mount just to
  /// immediately replace it.
  final BookingListFilter? Function()? pendingStatusTab;

  const AllBookingsScreen({
    super.key,
    this.initialStatusTab,
    this.pendingStatusTab,
  });

  @override
  State<AllBookingsScreen> createState() => AllBookingsScreenState();
}

class AllBookingsScreenState extends State<AllBookingsScreen>
    with AutomaticKeepAliveClientMixin<AllBookingsScreen> {
  // Kept alive across tab switches in the shell's PageView — without this,
  // Flutter disposes/remounts this screen when it scrolls out of view,
  // re-running initState's default "upcoming" load every time the Orders
  // tab is revisited, clobbering a filter just applied via
  // [applyStatusFilter] (e.g. from a dashboard summary card tap).
  @override
  bool get wantKeepAlive => true;

  int _activeActionTab = 0; // 0: Booking, 1: Sales, 2: Custom work
  BookingListFilter _activeStatusTab = BookingListFilter.upcoming;
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<DateFilter> _dateFilterNotifier = ValueNotifier(
    const DateFilter(),
  );
  final ValueNotifier<PurchaseMode?> _purchaseModeFilterNotifier =
      ValueNotifier(null);
  final ScrollController _scrollController = ScrollController();
  final ScrollController _statusTabsScrollController = ScrollController();
  // Whether the status tabs overflow; drives the room left for the scrollbar.
  final ValueNotifier<bool> _statusTabsScrollable = ValueNotifier(false);
  Timer? _debounce;

  bool _hasSalesFeature(UserEntity? userState) =>
      userState?.subscription?.features.contains(AppPremiumFeatures.sales) ??
      false;

  @override
  void initState() {
    super.initState();
    // A caller-provided pending filter (e.g. a dashboard summary-card tap
    // that landed before this screen finished mounting) takes priority over
    // the static initialStatusTab — both exist to pick the first load's
    // status up front, instead of loading 'upcoming' only to immediately
    // reload with the real target status.
    final pending = widget.pendingStatusTab?.call();
    if (pending != null) {
      _activeStatusTab = pending;
    } else if (widget.initialStatusTab != null) {
      _activeStatusTab = widget.initialStatusTab!;
    }
    _loadData();
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.addListener(_onScroll);
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (_activeActionTab == 1) {
        context.read<AllSalesBloc>().add(const AllSalesEvent.loadMoreSales());
      } else {
        context.read<AllBookingBloc>().add(
          const AllBookingEvent.loadNextPageBookings(),
        );
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _dateFilterNotifier.dispose();
    _purchaseModeFilterNotifier.dispose();
    _scrollController.dispose();
    _statusTabsScrollController.dispose();
    _statusTabsScrollable.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _loadData();
    });
  }

  void _loadData() {
    if (_activeActionTab == 1) {
      // Load sales data
      context.read<AllSalesBloc>().add(
        AllSalesEvent.loadSales(
          searchQuery: _searchController.text.trim().isEmpty
              ? null
              : _searchController.text.trim(),
          fromDate: _dateFilterNotifier.value.startDate?.format(reverse: true),
          toDate: _dateFilterNotifier.value.endDate?.format(reverse: true),
        ),
      );
    } else {
      // Load booking data
      context.read<AllBookingBloc>().add(
        AllBookingEvent.loadBookings(
          status: _activeStatusTab,
          searchQuery: _searchController.text.trim().isEmpty
              ? null
              : _searchController.text.trim(),
          startDate: _dateFilterNotifier.value.startDate?.format(),
          endDate: _dateFilterNotifier.value.endDate?.format(),
          purchaseMode: _purchaseModeFilterNotifier.value,
        ),
      );
    }
  }

  void _onStatusTabChanged(BookingListFilter filter) {
    // A tab click within this screen is a refinement of whatever the user
    // is already looking at, so search/date/purchase-mode filters persist.
    applyStatusFilter(filter);
  }

  /// Switches to [filter] and reloads, same as tapping a status tab on this
  /// screen. Exposed so external callers (e.g. the app shell, via a
  /// `GlobalKey<AllBookingsDesktopScreenState>`) can request a specific
  /// filter directly on the live screen state instead of dispatching a
  /// `loadBookings` event that would race this screen's own default load.
  ///
  /// [resetFilters] clears search/date-range/purchase-mode before loading —
  /// used for an external navigation (e.g. a dashboard summary card), which
  /// is a fresh entry into this screen and shouldn't inherit whatever
  /// search/date filters happened to be left over from a previous visit.
  void applyStatusFilter(
    BookingListFilter filter, {
    bool resetFilters = false,
  }) {
    if (resetFilters) {
      _searchController.clear();
      _dateFilterNotifier.value = const DateFilter();
      _purchaseModeFilterNotifier.value = null;
      // _searchController.clear() above fires _onSearchChanged, which would
      // otherwise schedule a redundant debounced _loadData() on top of the
      // immediate one below.
      _debounce?.cancel();
    }
    setState(() {
      _activeActionTab = 0;
      _activeStatusTab = filter;
    });
    _loadData();
    // Close the booking details drawer when switching status tabs
    context.read<DetailsDrawerCubit>().closeDrawer();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required by AutomaticKeepAliveClientMixin
    return BlocListener<UserCubit, UserEntity?>(
      listenWhen: (previous, current) {
        // Only trigger when shop actually changes
        if (previous == null || current == null) return false;
        return previous.shopDetails.id != current.shopDetails.id;
      },
      listener: (context, userState) {
        // When shop changes, reload data and close drawers
        if (userState != null) {
          _loadData();
          // Close drawers when shop changes
          context.read<DetailsDrawerCubit>().closeDrawer();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: MultiBlocListener(
          listeners: [
            BlocListener<AllBookingBloc, AllBookingState>(
              listener: (context, state) {
                state.mapOrNull(
                  loaded: (s) {
                    if (s.actionError != null) {
                      // Show SnackBar
                      context.showSnackBar(s.actionError!, isError: true);
                    }
                    // Keeps the status-tab highlight in sync when the active
                    // status is changed externally (e.g. a deep link from
                    // Dashboard dispatching loadBookings directly), not just
                    // via this screen's own tab taps.
                    if (s.status != null && s.status != _activeStatusTab) {
                      setState(() => _activeStatusTab = s.status!);
                    }
                  },
                );
                // If the loaded page didn't fill the viewport, there's no
                // scroll event to trigger loading the next page, so check
                // again after this frame renders.
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) _onScroll();
                });
              },
            ),
            BlocListener<AllSalesBloc, AllSalesState>(
              listener: (context, state) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) _onScroll();
                });
              },
            ),
          ],
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopHeader(),
                const SizedBox(height: 24),
                _buildFilterRow(),
                const SizedBox(height: 16),
                Expanded(child: _buildMainContent()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Row(
      children: [
        // IconButton(
        //   onPressed: () {},
        //   icon: const Icon(Icons.arrow_back, size: 20),
        //   padding: EdgeInsets.zero,
        //   constraints: const BoxConstraints(),
        // ),
        // const SizedBox(width: 12),
        // const Text(
        //   'All Orders > ',
        //   style: TextStyle(
        //     fontSize: 18,
        //     color: Colors.grey,
        //     fontWeight: FontWeight.w500,
        //   ),
        // ),
        Text(
          _activeActionTab == 1 ? 'Sales list' : 'Bookings list',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w400,
            color: AppColors.charcoal,
          ),
        ),
        const Spacer(),
        _buildActionTabs(),
      ],
    );
  }

  Widget _buildActionTabs() {
    return BlocBuilder<UserCubit, UserEntity?>(
      builder: (context, userState) {
        final hasSales = _hasSalesFeature(userState);
        final tabCount = hasSales ? 2 : 1;

        // If Sales tab was selected but is no longer available, reset to Booking.
        if (_activeActionTab >= tabCount) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(() => _activeActionTab = 0);
          });
        }

        return ModeToggleWidget<int>(
          selectedValue: _activeActionTab,
          onChanged: (index) {
            setState(() => _activeActionTab = index);
            _loadData();
            // Close the booking details drawer when switching tabs
            context.read<DetailsDrawerCubit>().closeDrawer();
          },
          tabs: [
            const ModeToggleTab(
              value: 0,
              label: 'Booking',
              icon: Icons.calendar_today_outlined,
            ),
            if (hasSales)
              const ModeToggleTab(
                value: 1,
                label: 'Sales',
                icon: Icons.shopping_cart_outlined,
              ),
          ],
        );
      },
    );
  }

  Widget _buildFilterRow() {
    // Hide status tabs when Sales tab is active
    if (_activeActionTab == 1) {
      return Row(children: [_buildSearchBar(), const Spacer()]);
    }

    return BlocBuilder<AllBookingBloc, AllBookingState>(
      builder: (context, state) {
        // Get status counts from the loaded state
        final statusCounts = state.maybeMap(
          loaded: (loadedState) => loadedState.statusCounts,
          orElse: () => null,
        );

        return Row(
          children: [
            Expanded(
              // The thumb is only painted when the tabs overflow, so the
              // scrollbar appears only when the row is actually scrollable.
              child: NotificationListener<ScrollMetricsNotification>(
                onNotification: (notification) {
                  _statusTabsScrollable.value =
                      notification.metrics.maxScrollExtent > 0;
                  return false;
                },
                child: Scrollbar(
                  controller: _statusTabsScrollController,
                  thumbVisibility: true,
                  thickness: 5,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _statusTabsScrollable,
                    builder: (context, isScrollable, child) =>
                        SingleChildScrollView(
                          controller: _statusTabsScrollController,
                          scrollDirection: Axis.horizontal,
                          // Room for the scrollbar only when it's shown.
                          padding: EdgeInsets.only(
                            bottom: isScrollable ? 10 : 0,
                          ),
                          child: child,
                        ),
                    child: Row(
                      children: BookingListFilter.values.map((filter) {
                        final isActive = _activeStatusTab == filter;

                        // Get count from API response
                        int count = 0;
                        if (statusCounts != null) {
                          count = statusCounts.fromFilter(filter);
                        }

                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Material(
                            elevation: isActive ? 3 : 1,
                            shadowColor: isActive
                                ? AppColors.purpleAccent.withValues(alpha: 0.3)
                                : Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                            child: InkWell(
                              onTap: () => _onStatusTabChanged(filter),
                              borderRadius: BorderRadius.circular(8),
                              hoverColor: const Color(0xFFE7E4FF)
                                  .withValues(alpha: 0.5),
                              splashColor: AppColors.purpleAccent.withValues(
                                alpha: 0.2,
                              ),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? const Color(0xFFE7E4FF)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    width: isActive ? 1.5 : 1,
                                    color: isActive
                                        ? AppColors.purpleAccent.withValues(
                                            alpha: 0.3,
                                          )
                                        : Colors.grey.shade300,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      filter.label,
                                      style: TextStyle(
                                        color: isActive
                                            ? AppColors.purpleAccent
                                            : Colors.grey.shade600,
                                        fontWeight: isActive
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                        fontSize: 10,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isActive
                                            ? AppColors.purpleAccent
                                            : Colors.grey.shade200,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        '$count',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: isActive
                                              ? Colors.white
                                              : Colors.grey.shade700,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            _buildSearchBar(),
            const SizedBox(width: 12),
            _buildDownloadReportButton(),
          ],
        );
      },
    );
  }

  Widget _buildDownloadReportButton() => Tooltip(
    message: 'Download ${_activeStatusTab.label} bookings report (PDF)',
    child: SizedBox(
      height: 40,
      child: OutlinedButton.icon(
        onPressed: () => _showDateFilterModal(context, forDownload: true),
        icon: const Icon(Icons.download_outlined, size: 18),
        label: const Text('Report'),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.purpleAccent,
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    ),
  );

  Widget _buildSearchBar() {
    return Container(
      width: 350,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFE7E4FF).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Icon(Icons.search, size: 20, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: _activeActionTab == 1
                    ? 'Search sales...'
                    : 'Search in ${_activeStatusTab.label}...',
                hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(height: 20, width: 1, color: Colors.grey.shade300),
          const SizedBox(width: 8),
          ListenableBuilder(
            listenable: Listenable.merge([
              _dateFilterNotifier,
              _purchaseModeFilterNotifier,
            ]),
            builder: (context, _) {
              final hasFilter =
                  _dateFilterNotifier.value.hasActiveFilter ||
                  _purchaseModeFilterNotifier.value != null;
              return InkWell(
                onTap: () => _showDateFilterModal(context),
                borderRadius: BorderRadius.circular(4),
                child: Icon(
                  hasFilter ? Icons.filter_list_alt : Icons.tune,
                  size: 20,
                  color: hasFilter
                      ? AppColors.purpleAccent
                      : Colors.grey.shade600,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Opens the shared date / purchase-type dialog in one of two modes:
  ///
  /// - **Filter** (default): every change is applied to the list right away.
  /// - **Download** ([forDownload]): pre-filled with the list's current
  ///   filters, but changes stay local to the dialog and are only used to
  ///   download the PDF report for the active status tab on Apply. The
  ///   list's filters are left untouched.
  void _showDateFilterModal(BuildContext context, {bool forDownload = false}) {
    // Hide the purchase-type filter for Sales, which has no purchase mode.
    // The report is booking-only, so download mode always shows it.
    final showPurchaseModeFilter = forDownload || _activeActionTab != 1;

    // Download mode collects the selection here instead of applying it.
    var selectedPurchaseMode = _purchaseModeFilterNotifier.value;

    showDateFilterDialog(
      context: context,
      isGeneratePdf: forDownload,
      showExportTypeSelector: false,
      initialStartDate: _dateFilterNotifier.value.startDate,
      initialEndDate: _dateFilterNotifier.value.endDate,
      showCheckboxOptions: showPurchaseModeFilter,
      title: 'Purchase Type',
      buttonText: forDownload
          ? 'Download ${_activeStatusTab.label} Report'
          : null,
      selectionStrategy: CheckboxSelectionStrategy.exclusiveStrategy(
        PurchaseMode.filteredValues.map((e) => e.value).toList(),
      ),
      checkboxOptions: [
        for (final mode in PurchaseMode.filteredValues)
          CheckboxOption(
            id: mode.value,
            label: mode.label,
            isSelected: selectedPurchaseMode == mode,
          ),
      ],
      onDateFilterChanged: (startDate, endDate) {
        // Download mode reads the dates from the Apply callback instead.
        if (forDownload) return;
        _dateFilterNotifier.value = _dateFilterNotifier.value.copyWith(
          startDate: startDate,
          endDate: endDate,
        );
        _loadData();
        if (!showPurchaseModeFilter) Navigator.pop(context);
      },
      onCheckboxChanged: (options) {
        selectedPurchaseMode = purchaseModeFromOptions(options);
        if (forDownload) return;
        _purchaseModeFilterNotifier.value = selectedPurchaseMode;
        _loadData();
      },
      onApplyButtonPressed: (_, startDate, endDate) {
        Navigator.pop(context);
        if (!forDownload) return;
        BookingReportPdfDownloader.download(
          context,
          BookingReportRequestEntity(
            status: _activeStatusTab,
            startDate: startDate,
            endDate: endDate,
            purchaseMode: selectedPurchaseMode,
          ),
        );
      },
    );
  }

  PurchaseMode? purchaseModeFromOptions(List<CheckboxOption> options) {
    final selected = options.firstWhereOrNull((o) => o.isSelected);
    if (selected == null) return null;
    return PurchaseMode.filteredValues.firstWhereOrNull(
      (mode) => mode.value == selected.id,
    );
  }

  Widget _buildMainContent() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: _activeActionTab == 1
          ? _buildSalesContent()
          : BlocBuilder<AllBookingBloc, AllBookingState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () => const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.purpleAccent,
                    ),
                  ),
                  loaded:
                      (
                        bookings,
                        _,
                        __,
                        ___,
                        ____,
                        _____,
                        ______,
                        _______,
                        ________,
                        _________,
                      ) {
                        if (bookings.isEmpty)
                          return const Center(child: Text('No bookings found'));
                        return _buildTable(bookings);
                      },
                  error: (msg) => Center(child: Text('Error: $msg')),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
    );
  }

  Widget _buildSalesContent() {
    return BlocBuilder<AllSalesBloc, AllSalesState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.purpleAccent),
          ),
          loaded: (sales, _, __, ___, ____, _____) {
            if (sales.isEmpty) {
              return const Center(child: Text('No sales found'));
            }
            return _buildSalesTable(sales);
          },
          error: (msg) => Center(child: Text('Error: $msg')),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildSalesTable(List<SaleEntity> sales) {
    return BlocBuilder<AllSalesBloc, AllSalesState>(
      builder: (context, state) {
        final isPaginating = state.maybeWhen(
          loaded: (_, __, ___, isPaginating, ____, _____) => isPaginating,
          orElse: () => false,
        );

        return ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.zero,
          itemCount: sales.length + 1, // +1 for header
          itemBuilder: (context, index) {
            if (index == 0) return _buildTableHeader();
            final itemIndex = index - 1;

            if (itemIndex < sales.length) {
              return _buildSalesTableRow(sales[itemIndex]);
            } else {
              if (isPaginating) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              } else {
                return const SizedBox(height: 20); // Bottom padding
              }
            }
          },
        );
      },
    );
  }

  Widget _buildTable(List<DesktopBookingItemEntity> bookings) {
    return BlocBuilder<AllBookingBloc, AllBookingState>(
      builder: (context, state) {
        final isPaginating = state.maybeMap(
          loaded: (value) => value.isPaginating,
          orElse: () => false,
        );

        return ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.zero,
          itemCount: bookings.length + 1, // +1 for header
          itemBuilder: (context, index) {
            if (index == 0) return _buildTableHeader();
            final itemIndex = index - 1;

            if (itemIndex < bookings.length) {
              return AllBookingsBookingTableRow(
                booking: bookings[itemIndex],
                showBookedDate: _showBookedDate,
              );
            } else {
              // Loading indicator or bottom padding
              if (isPaginating) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              } else {
                return const SizedBox(height: 20);
              }
            }
          },
        );
      },
    );
  }

  /// The "All" filter is based on the booked (created) date, not pickup.
  bool get _showBookedDate => _activeStatusTab == BookingListFilter.all;

  Widget _buildTableHeader() => _activeActionTab == 1
      ? const AllBookingsSalesTableHeader()
      : AllBookingsBookingTableHeader(showBookedDate: _showBookedDate);

  Widget _buildSalesTableRow(SaleEntity sale) =>
      AllBookingsSalesTableRow(sale: sale);
}
