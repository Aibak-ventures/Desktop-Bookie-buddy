import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_error_text_widget.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_bloc/booking_details_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_payment_history_cubit/booking_details_payment_history_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_security_refund_history_cubit/booking_details_security_refund_history_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/booking_details_action_bar.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_customer_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_dates_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_documents_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_header_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_items_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_other_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_payment_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_security_refund_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:material_ui/material_ui.dart';

/// The actual booking-details view: every section (header, dates, items,
/// customer, payment, security/refund, other, documents) plus the bottom
/// action bar, driven by [BookingDetailsBloc]. Content-wise this is
/// screen-equivalent — it just happens to always be shown inside
/// [BookingDetailsDrawer]'s slide-in chrome rather than a full-screen route.
class BookingDetailsContent extends StatelessWidget {
  final int selectedBookingId;

  const BookingDetailsContent({super.key, required this.selectedBookingId});

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookingDetailsBloc, BookingDetailsState>(
      // The open histories show the previous details' entries.
      listenWhen: (previous, current) =>
          current.booking != null && previous.booking != current.booking,
      listener: (context, _) {
        context
            .read<BookingDetailsPaymentHistoryCubit>()
            .collapsePaymentHistory();
        context
            .read<BookingDetailsSecurityRefundHistoryCubit>()
            .collapseHistory();
      },
      child: BlocBuilder<BookingDetailsBloc, BookingDetailsState>(
        builder: (context, state) {
          final isSelected = state.bookingId == selectedBookingId;
          final loadError = state.loadError;
          if (isSelected && loadError != null) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: CustomErrorWidget(
                errorText: loadError,
                onRetry: () => context.read<BookingDetailsBloc>().add(
                  BookingDetailsEvent.fetchBookingDetails(selectedBookingId),
                ),
              ),
            );
          }
          final booking = state.booking;
          if (!isSelected || booking == null) {
            return const Center(
              child: SpinKitFadingCircle(color: AppColors.purple),
            );
          }
          return Stack(
            fit: StackFit.expand,
            children: [
              // One action at a time.
              AbsorbPointer(
                absorbing: state.isUpdating,
                child: _details(booking),
              ),
              if (state.isUpdating)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(color: AppColors.purple),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _details(BookingDetailsEntity booking) => Column(
    key: ValueKey(booking.id),
    children: [
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookingDetailsHeaderSection(booking: booking),
              const SizedBox(height: 20),
              BookingDetailsDatesSection(booking: booking),
              const SizedBox(height: 20),
              BookingDetailsItemsSection(booking: booking),
              const SizedBox(height: 20),
              BookingDetailsCustomerSection(booking: booking),
              const SizedBox(height: 20),
              BookingDetailsPaymentSection(booking: booking),
              const SizedBox(height: 20),
              BookingDetailsSecurityRefundSection(booking: booking),
              const SizedBox(height: 20),
              BookingDetailsOtherSection(booking: booking),
              if (booking.documents.isNotEmpty) ...[
                const SizedBox(height: 20),
                BookingDetailsDocumentsSection(booking: booking),
              ],
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      BookingDetailsActionBar(booking: booking),
    ],
  );
}
