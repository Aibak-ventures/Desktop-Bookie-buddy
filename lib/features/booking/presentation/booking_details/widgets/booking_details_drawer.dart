import 'dart:developer';

import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/common/models/unavailable_products_response_model.dart';
import 'package:bookie_buddy_web/core/common/widgets/details_drawer_shell.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_bloc/booking_details_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/booking_details_content.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/dialogs/unavailable_products_dialog.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Rendered by [GlobalDetailsDrawer], permanently mounted alongside
/// [SalesDetailsDrawer] so its `BlocListener` is always subscribed and never
/// misses the transition into `DetailsDrawerType.booking` — including the
/// very first time it opens. Every listener/visibility check below is
/// therefore gated on `drawerState.type == DetailsDrawerType.booking`, not
/// just `isOpen`, so a sales-drawer id change never triggers this drawer.
///
/// Callers never build this directly — open it from anywhere via
/// `context.read<DetailsDrawerCubit>().open(DetailsDrawerType.booking, id)`.
class BookingDetailsDrawer extends StatelessWidget {
  const BookingDetailsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DetailsDrawerCubit, DetailsDrawerState>(
          listenWhen: detailsDrawerOpenedFor(DetailsDrawerType.booking),
          listener: (context, drawerState) {
            context.read<BookingDetailsBloc>().add(
              BookingDetailsEvent.fetchBookingDetails(drawerState.selectedId!),
            );
          },
        ),
        // Here rather than in the content, so an action that ends after the
        // drawer closed is still reported.
        BlocListener<BookingDetailsBloc, BookingDetailsState>(
          listenWhen: (previous, current) =>
              current.outcome != null && previous.outcome != current.outcome,
          listener: (context, state) => _onOutcome(context, state.outcome!),
        ),
      ],
      child: BlocBuilder<DetailsDrawerCubit, DetailsDrawerState>(
        builder: (context, drawerState) {
          final isThisOpen = drawerState.isOpenFor(DetailsDrawerType.booking);
          final selectedBookingId = drawerState.selectedId;
          return DetailsDrawerShell(
            isOpen: isThisOpen,
            onClose: () => context.read<DetailsDrawerCubit>().closeDrawer(),
            trailing: !isThisOpen || selectedBookingId == null
                ? null
                : IconButton(
                    icon: const Icon(Icons.refresh, size: 24),
                    onPressed: () {
                      context.read<BookingDetailsBloc>().add(
                        BookingDetailsEvent.fetchBookingDetails(
                          selectedBookingId,
                        ),
                      );
                    },
                    tooltip: 'Refresh',
                    color: Colors.grey.shade600,
                    hoverColor: Colors.grey.shade100,
                  ),
            child: !isThisOpen || selectedBookingId == null
                ? const SizedBox.shrink()
                : BookingDetailsContent(selectedBookingId: selectedBookingId),
          );
        },
      ),
    );
  }

  void _onOutcome(BuildContext context, BookingDetailsOutcome outcome) {
    switch (outcome) {
      case BookingDetailsSuccess(
        :final bookingId,
        :final message,
        :final closesDetails,
      ):
        if (message != null) context.showSnackBar(message);
        final drawer = context.read<DetailsDrawerCubit>();
        // The drawer may have moved on to another booking or a sale.
        if (closesDetails &&
            drawer.state.isOpenFor(DetailsDrawerType.booking) &&
            drawer.state.selectedId == bookingId) {
          drawer.closeDrawer();
        }
      case BookingDetailsFailure():
        _showFailure(context, outcome);
    }
  }

  void _showFailure(BuildContext context, BookingDetailsFailure failure) {
    final BookingDetailsFailure(:message, :error, :products) = failure;
    // A structured payload means the API named the conflicting
    // variant — show which products blocked the action instead of a
    // bare snackbar.
    if (error is Map<String, dynamic>) {
      try {
        final conflict = UnavailableProductsResponseModel.fromJson(error)
            .toEntity();

        // Without a window, or without an item the conflict actually
        // points at, there is nothing for the dialog to show — say it
        // in a snackbar instead of failing silently.
        final unavailableItems = UnavailableProductsDialog.matchingItems(
          conflict,
          products ?? const [],
        );

        if (conflict.dateFrom != null &&
            conflict.dateTo != null &&
            unavailableItems.isNotEmpty) {
          UnavailableProductsDialog.show(
            context: context,
            conflict: conflict,
            unavailableItems: unavailableItems,
          );
          return;
        }
        context.showSnackBar(conflict.message ?? message, isError: true);
        return;
      } catch (e, stack) {
        log('Failed to parse stock conflict: $e', stackTrace: stack);
      }
    }
    context.showSnackBar(message, isError: true);
  }
}
