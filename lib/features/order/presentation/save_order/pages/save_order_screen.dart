import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/global_loading_overlay.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/core/ui/mixins/discard_on_pop_mixin.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_left_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/cubit/save_sales_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_form.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_created_dialog.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_edit_app_bar.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_type_tabs.dart';
import 'package:bookie_buddy_web/features/staff/presentation/bloc/staff_search_cubit/staff_search_cubit.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Create or edit an order.
///
/// - Create (no [editSale] / [editBooking]): type tabs on top; switching
///   type resets the form (after the discard prompt if it has changes).
/// - Edit: opens the record's form directly, without tabs.
///
/// The screen owns the active form controller and its own staff/product
/// search cubits, so it never shares a selection with another open screen.
class SaveOrderScreen extends StatefulWidget {
  const SaveOrderScreen({
    this.onClose,
    this.editSale,
    this.editBooking,
    super.key,
  }) : assert(
         editSale == null || editBooking == null,
         'Edit one record at a time',
       );

  /// How a create screen hosted by the app shell leaves (instead of a pop).
  final VoidCallback? onClose;

  /// The sale to edit.
  final SaleDetailsEntity? editSale;

  /// The booking to edit.
  final BookingDetailsEntity? editBooking;

  @override
  State<SaveOrderScreen> createState() => SaveOrderScreenState();
}

class SaveOrderScreenState extends State<SaveOrderScreen>
    with DiscardOnPopMixin {
  // Old booking arrives in phase 5.
  static const _readyTypes = {OrderType.sales, OrderType.booking};

  late OrderType _type = !_isEdit ? .booking : _typeFromEdit;

  OrderType get _typeFromEdit => widget.editBooking != null ? .booking : .sales;

  late final _staffSearch = StaffSearchCubit(getStaffs: getIt.get());

  /// Searches the products of the current type (a booking searches what's
  /// free on its dates), so it's replaced with each new form: whoever
  /// replaces a form closes the old one first.
  late OrderProductSearchCubit _productSearch;

  SaveSalesFormController? _salesForm;
  SaveBookingFormController? _bookingForm;
  SaveSalesFormCubit _saveSales = SaveSalesFormCubit();
  List<OrderFieldError> _errors = const [];

  bool get _isEdit => widget.editSale != null || widget.editBooking != null;

  @override
  void initState() {
    super.initState();
    _staffSearch.getAllStaffs(
      widget.editSale?.staffId ?? widget.editBooking?.staffId,
    );
    _startForm();
  }

  @override
  void dispose() {
    _salesForm?.dispose();
    _bookingForm?.dispose();
    _saveSales.close();
    _staffSearch.close();
    _productSearch.close();
    super.dispose();
  }

  @override
  bool get isDirty =>
      (_salesForm?.isDirty ?? false) || (_bookingForm?.isDirty ?? false);

  @override
  bool get isBusy => _saveSales.state.isSaving;

  @override
  String get busyPopMessage => 'Please wait, the order is being saved.';

  @override
  void closeScreen([dynamic result]) =>
      widget.onClose != null ? widget.onClose!() : super.closeScreen(result);

  /// A fresh form for the current type (create), or the record (edit).
  void _startForm() {
    _salesForm?.dispose();
    _salesForm = null;
    _bookingForm?.dispose();
    _bookingForm = null;
    _errors = const [];
    _staffSearch.clearSelectedStaff();
    final user = context.read<UserCubit>().state;
    switch (_type) {
      case OrderType.sales:
        final sale = widget.editSale;
        _salesForm = sale != null
            ? SaveSalesFormController.edit(sale)
            : SaveSalesFormController.create(shop: user?.shopDetails);
      case OrderType.booking:
        final booking = widget.editBooking;
        _bookingForm = booking != null
            ? SaveBookingFormController.edit(
                booking,
                fallbackCoolingMode:
                    user?.shopSettings.coolingPeriodMode ??
                    CoolingPeriodMode.after,
              )
            : SaveBookingFormController.create(
                shop: user?.shopDetails,
                settings: user?.shopSettings,
              );
      case OrderType.oldBooking:
        break;
    }
    _productSearch = OrderProductSearchCubit(
      type: _type,
      bookingId: widget.editBooking?.id,
    );
  }

  /// Starts over after a successful create (the screen stays alive in the
  /// shell, so it must not keep the saved order on screen).
  void _reset() => setState(() {
    _saveSales.close();
    _saveSales = SaveSalesFormCubit();
    _productSearch.close();
    _startForm();
  });

  Future<void> _switchType(OrderType type) async {
    if (type == _type || !await confirmLeave()) return;
    setState(() {
      _type = type;
      _productSearch.close();
      _startForm();
    });
  }

  void _confirmSales() {
    final form = _salesForm!;
    final errors = form.validate();
    setState(() => _errors = errors);
    if (errors.isNotEmpty) {
      context.showSnackBar(errors.first.message, isError: true);
      return;
    }
    final request = form.buildRequest();
    if (request == null) {
      context.showSnackBar('Nothing to change');
      closeScreen();
      return;
    }
    _saveSales.save(request);
  }

  Future<void> _onSalesSaveState(
    BuildContext context,
    OrderSaveState state,
  ) async {
    if (state.isSaving) {
      GlobalLoadingOverlay.show(context, text: 'Saving...');
      return;
    }
    GlobalLoadingOverlay.hide();
    state.mapOrNull(
      failure: (f) => context.showSnackBar(f.message, isError: true),
    );
    if (!state.isSaved) return;

    if (_isEdit) {
      context.showSnackBar('Sale updated successfully');
      closeScreen(true);
      return;
    }
    final openedDetails = await OrderCreatedDialog.show(
      context,
      type: OrderType.sales,
      id: state.mapOrNull(saved: (s) => s.id),
    );
    if (!mounted) return;
    _reset();
    // Leaving the tab would close the details drawer the user just opened.
    if (!openedDetails) closeScreen(true);
  }

  @override
  Widget build(BuildContext context) => guardDiscard(
    child: MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _staffSearch),
        BlocProvider.value(value: _productSearch),
        BlocProvider.value(value: _saveSales),
      ],
      // Edit opens as its own page, so it brings its Scaffold (fields need a
      // Material ancestor); create lives inside the shell's.
      child: _isEdit
          ? Scaffold(backgroundColor: _background, body: _content())
          : Material(color: _background, child: _content()),
    ),
  );

  static const _background = Color(0xFFF5F6FA);

  Widget _content() => Column(
    children: [
      if (_isEdit)
        OrderEditAppBar(
          recordName: _type.recordName,
          reference:
              widget.editBooking?.invoiceId ??
              widget.editSale?.invoiceId ??
              'N/A',
          onBack: requestPop,
        )
      else
        OrderTypeTabs(
          types: OrderType.values,
          selected: _type,
          onSelected: _switchType,
        ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: _body(),
        ),
      ),
    ],
  );

  Widget _body() {
    if (_bookingForm case final bookingForm?) return _bookingBody(bookingForm);
    final salesForm = _salesForm;
    if (!_readyTypes.contains(_type) || salesForm == null) {
      return Center(
        child: Text(
          '${_type.label} is coming in the next phase of the refactor.',
          style: TextStyle(color: Colors.grey.shade600),
        ),
      );
    }
    return BlocListener<SaveSalesFormCubit, OrderSaveState>(
      // The save cubit is replaced after a create; listen to the current one.
      key: ObjectKey(_saveSales),
      listener: _onSalesSaveState,
      child: SaveSalesForm(
        key: ObjectKey(salesForm),
        form: salesForm,
        errors: _errors,
        onConfirm: _confirmSales,
      ),
    );
  }

  // TODO(order-refactor): client details (4c), payment and saving (4d, 4f).
  Widget _bookingBody(SaveBookingFormController form) => OrderTwoPanelLayout(
    left: SaveBookingLeftPanel(key: ObjectKey(form), form: form),
    right: OrderDetailsSidePanel(
      children: [
        Text(
          'Client details and payment come in the next steps.',
          style: TextStyle(color: Colors.grey.shade600),
        ),
      ],
    ),
  );
}
