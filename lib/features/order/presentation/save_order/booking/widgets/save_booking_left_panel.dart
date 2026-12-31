import 'dart:developer';

import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_customization_view.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_schedule_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_unavailable_products_dialog.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_products_panel.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/utils/debouncer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The booking form's left side: the dates card above the products.
///
/// Keeps the product search on the booking's dates: whenever the dates,
/// times or cooling period change (and once on edit, when it opens), the
/// search moves to the new availability window and the cart is checked
/// again; lines no longer available are listed for the user to remove or
/// keep (the old screens' rules, see `BookingProductLoader`).
///
/// Reads [OrderProductSearchCubit] from the context.
class SaveBookingLeftPanel extends StatefulWidget {
  const SaveBookingLeftPanel({
    required this.form,
    this.isCustomizing = false,
    this.onCloseCustomization,
    super.key,
  });

  final SaveBookingFormController form;

  /// Shows the customization view in place of the products.
  final bool isCustomizing;
  final VoidCallback? onCloseCustomization;

  @override
  State<SaveBookingLeftPanel> createState() => _SaveBookingLeftPanelState();
}

class _SaveBookingLeftPanelState extends State<SaveBookingLeftPanel> {
  static const _customizationKey = ValueKey('customization');

  final _searchFocus = FocusNode(debugLabel: 'product search');

  /// Waits for the dates to settle before checking the cart (as the old
  /// screens did), so quick changes send one check.
  final _cartCheck = Debouncer(delay: const Duration(milliseconds: 300));

  SaveBookingFormController get _form => widget.form;
  OrderProductSearchCubit get _search =>
      context.read<OrderProductSearchCubit>();

  @override
  void initState() {
    super.initState();
    _search.setWindow(_form.schedule.availabilityWindow);
    if (_form.isEdit) _checkCart();
    _form.schedule.addListener(_onScheduleChanged);
  }

  @override
  void dispose() {
    _form.schedule.removeListener(_onScheduleChanged);
    _cartCheck.cancel();
    _searchFocus.dispose();
    super.dispose();
  }

  /// Extra days and the booked date don't move the window, so they cause
  /// no search.
  void _onScheduleChanged() {
    final window = _form.schedule.availabilityWindow;
    if (window == _search.window) return;
    _search.setWindow(window);
    _cartCheck.run(_checkCart);
  }

  /// Checks the cart for the current window; a result for older dates is
  /// dropped.
  Future<void> _checkCart() async {
    final variantIds = _form.cart.variantIds;
    if (variantIds.isEmpty) return;
    final window = _search.window;
    final List<ProductEntity> fresh;
    try {
      fresh = await _search.availabilityOf(variantIds);
    } catch (e, stack) {
      log('Checking the cart availability failed: $e', stackTrace: stack);
      return;
    }
    if (!mounted || _search.window != window) return;
    final unavailable = _form.cart.applyAvailability(fresh);
    if (unavailable.isEmpty) return;
    final choice = await SaveBookingUnavailableProductsDialog.show(
      context,
      lines: unavailable,
      conflictsByVariantId: {
        for (final product in fresh)
          for (final variant in product.variants)
            if (variant.conflicts.isNotEmpty) variant.id: variant.conflicts,
      },
      pickupDate: _form.schedule.pickupDate,
      returnDate: _form.schedule.returnDate,
    );
    if (!mounted) return;
    switch (choice) {
      case SaveBookingRemoveUnavailable():
        unavailable.forEach(_form.cart.remove);
      case SaveBookingOpenConflict(:final bookingId):
        context.read<DetailsDrawerCubit>().openBooking(bookingId);
      case SaveBookingKeepUnavailable():
        break;
    }
  }

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: const Duration(milliseconds: 400),
    transitionBuilder: (child, animation) => SlideTransition(
      position: Tween<Offset>(
        begin: Offset(child.key == _customizationKey ? 1 : -1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut)),
      child: child,
    ),
    child: widget.isCustomizing
        ? SaveBookingCustomizationView(
            key: _customizationKey,
            cart: _form.cart,
            onBack: () => widget.onCloseCustomization?.call(),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SaveBookingScheduleSection(
                schedule: _form.schedule,
                onDone: _searchFocus.requestFocus,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: OrderProductsPanel(
                  key: const ValueKey('products'),
                  cart: _form.cart,
                  isSales: false,
                  isEdit: _form.isEdit,
                  days: _form.schedule,
                  searchFocusNode: _searchFocus,
                ),
              ),
            ],
          ),
  );
}
