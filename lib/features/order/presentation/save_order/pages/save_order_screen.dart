import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/global_loading_overlay.dart';
import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/core/ui/mixins/discard_on_pop_mixin.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/client/presentation/bloc/client_cubit/client_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/cubit/save_booking_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_form.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/controllers/save_old_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/cubit/save_old_booking_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/widgets/save_old_booking_form.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/cubit/save_sales_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_form.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_created_dialog.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_edit_app_bar.dart';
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
  late OrderType _type = !_isEdit ? .booking : _typeFromEdit;

  OrderType get _typeFromEdit => widget.editBooking != null ? .booking : .sales;

  late final _staffSearch = StaffSearchCubit();
  late final _clientSearch = ClientCubit();

  /// Searches the products of the current type (a booking searches what's
  /// free on its dates), so it's replaced with each new form: whoever
  /// replaces a form closes the old one first.
  late OrderProductSearchCubit _productSearch;

  /// Adds scanned products to [_form]'s cart; replaced with it, except that
  /// scanner mode stays on for the next order.
  late OrderProductScanCubit _productScan;

  /// The current type's form.
  late OrderFormController _form;

  /// Saves [_form]: made with it (its type's cubit) and closed with it, so
  /// a new form never sees the last one's saved/failed state.
  late OrderSaveCubit _save;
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
    _form.dispose();
    _save.close();
    _staffSearch.close();
    _clientSearch.close();
    _productSearch.close();
    _productScan.close();
    super.dispose();
  }

  @override
  bool get isDirty => _form.isDirty;

  @override
  bool get isBusy => _save.state.isSaving;

  @override
  String get busyPopMessage => 'Please wait, the order is being saved.';

  @override
  void closeScreen([dynamic result]) =>
      widget.onClose != null ? widget.onClose!() : super.closeScreen(result);

  /// A fresh form for the current type (create), or the record (edit).
  void _startForm({bool replacing = false}) {
    if (replacing) {
      _form.dispose();
      _save.close();
      _productScan.close();
    }
    _errors = const [];
    _staffSearch.clearSelectedStaff();
    _clientSearch.clearSelected();
    final user = context.read<UserCubit>().state;
    final sale = widget.editSale;
    final booking = widget.editBooking;
    final (OrderFormController form, OrderSaveCubit save) = switch (_type) {
      OrderType.sales => (
        sale != null
            ? SaveSalesFormController.edit(sale)
            : SaveSalesFormController.create(shop: user?.shopDetails),
        SaveSalesFormCubit(),
      ),
      OrderType.booking => (
        booking != null
            ? SaveBookingFormController.edit(
                booking,
                fallbackCoolingMode:
                    user?.shopSettings.coolingPeriodMode ??
                    CoolingPeriodMode.after,
              )
            : SaveBookingFormController.create(
                shop: user?.shopDetails,
                settings: user?.shopSettings,
              ),
        SaveBookingFormCubit(),
      ),
      OrderType.oldBooking => (
        SaveOldBookingFormController(),
        SaveOldBookingFormCubit(),
      ),
    };
    _form = form;
    _save = save;
    _productSearch = OrderProductSearchCubit(
      type: _type,
      bookingId: widget.editBooking?.id,
    );
    _productScan = OrderProductScanCubit(
      cart: form.cart,
      search: _productSearch,
      isSaving: () => save.state.isSaving,
      isScannerOn: replacing && _productScan.state.isScannerOn,
    );
  }

  /// Starts over after a successful create (the screen stays alive in the
  /// shell, so it must not keep the saved order on screen).
  void _reset() => setState(() {
    _productSearch.close();
    _startForm(replacing: true);
  });

  Future<void> _switchType(OrderType type) async {
    if (type == _type || !await confirmLeave()) return;
    setState(() {
      _type = type;
      _productSearch.close();
      _startForm(replacing: true);
    });
  }

  /// Runs [confirm], unless a scanned product is still on its way: the order
  /// would be saved without it.
  void _confirm(VoidCallback confirm) {
    if (!_productScan.state.isLookingUp) return confirm();
    context.showSnackBar(
      'Still finding a scanned product. Try again in a moment.',
      isError: true,
    );
  }

  /// Tells why a code wasn't added, wherever the user is in the form.
  void _onScanError(BuildContext context, OrderProductScanState state) {
    // The code dialog lists them itself.
    if (ModalRoute.of(context)?.isCurrent ?? true) {
      context.showSnackBar(state.errors.first, isError: true);
    }
  }

  /// Validates [form] and shows what's wrong (highlighted fields and the
  /// first message); `true` when there's nothing.
  bool _isValid(OrderFormController form) {
    final errors = form.validate();
    setState(() => _errors = errors);
    if (errors.isEmpty) return true;
    context.showSnackBar(errors.first.message, isError: true);
    return false;
  }

  void _confirmSales(SaveSalesFormController form, SaveSalesFormCubit save) {
    if (!_isValid(form)) return;
    final request = form.buildRequest();
    if (request == null) {
      context.showSnackBar('Nothing to change');
      closeScreen();
      return;
    }
    save.save(request);
  }

  void _confirmBooking(
    SaveBookingFormController form,
    SaveBookingFormCubit save,
  ) {
    // One person per unit: drop measurements beyond a lowered quantity
    // before saving (as the old screens did), and say so.
    final removed = form.cart.fitMeasurementsToQuantity();
    if (removed != null) context.showSnackBar(removed);
    if (!_isValid(form)) return;
    final booking = widget.editBooking;
    if (booking == null) {
      save.create(form.buildCreate());
      return;
    }
    final changes = form.buildUpdate();
    if (changes == null) {
      context.showSnackBar('Nothing to change');
      closeScreen();
      return;
    }
    save.update(booking.id, changes);
  }

  void _confirmOldBooking(
    SaveOldBookingFormController form,
    SaveOldBookingFormCubit save,
  ) {
    if (_isValid(form)) save.create(form.buildCreate());
  }

  /// Shows the save: a loading overlay, the failure, then on edit
  /// "updated" and close; on create the "created" dialog and a fresh form.
  Future<void> _onSaveState(BuildContext context, OrderSaveState state) async {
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
      context.showSnackBar('${_type.recordName} updated successfully');
      closeScreen(true);
      return;
    }
    final openedDetails = await OrderCreatedDialog.show(
      context,
      type: _type,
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
        BlocProvider.value(value: _clientSearch),
        BlocProvider.value(value: _productSearch),
        BlocProvider.value(value: _productScan),
      ],
      // Keeps Tab inside the form: past the last field it wraps to the first
      // instead of moving on to the shell (nav bar, search, settings). The
      // mouse can still go anywhere.
      child: FocusScope(
        // Edit opens as its own page, so it brings its Scaffold (fields need
        // a Material ancestor); create lives inside the shell's.
        debugLabel: 'SaveOrderScreen FocusScope',
        child: _isEdit
            ? Scaffold(backgroundColor: _background, body: _content())
            : Material(color: _background, child: _content()),
      ),
    ),
  );

  static const _background = Color(0xFFF5F6FA);

  Widget _content() {
    final hasSales = context.select(
      (UserCubit c) => c.hasFeature(AppPremiumFeatures.sales),
    );
    if (!hasSales && !_isEdit && _type == .sales) {
      // The shop lost the sales feature (e.g. a shop switch) mid-sale.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _type != .sales) return;
        setState(() {
          _type = .booking;
          _productSearch.close();
          _startForm(replacing: true);
        });
      });
    }
    return Column(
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
            types: [
              for (final type in OrderType.values)
                if (type != .sales || hasSales) type,
            ],
            selected: _type,
            onSelected: _switchType,
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: BlocListener<OrderProductScanCubit, OrderProductScanState>(
              listenWhen: (old, now) => now.failureCount > old.failureCount,
              listener: _onScanError,
              child: _body(),
            ),
          ),
        ),
      ],
    );
  }

  /// The current form, matched by its type.
  Widget _body() => switch ((_form, _save)) {
    (final SaveSalesFormController form, final SaveSalesFormCubit save) =>
      _salesBody(form, save),
    (final SaveBookingFormController form, final SaveBookingFormCubit save) =>
      _bookingBody(form, save),
    (
      final SaveOldBookingFormController form,
      final SaveOldBookingFormCubit save,
    ) =>
      _oldBookingBody(form, save),
    // _startForm always pairs a form with its own type's cubit.
    _ => throw StateError('No body for ${_form.runtimeType}'),
  };

  Widget _salesBody(SaveSalesFormController form, SaveSalesFormCubit save) =>
      BlocListener<SaveSalesFormCubit, OrderSaveState>(
        // A new form brings a new save cubit; listen to the current one.
        key: ObjectKey(save),
        bloc: save,
        listener: _onSaveState,
        child: SaveSalesForm(
          key: ObjectKey(form),
          form: form,
          errors: _errors,
          onConfirm: () => _confirm(() => _confirmSales(form, save)),
        ),
      );

  Widget _bookingBody(
    SaveBookingFormController form,
    SaveBookingFormCubit save,
  ) => BlocListener<SaveBookingFormCubit, OrderSaveState>(
    key: ObjectKey(save),
    bloc: save,
    listener: _onSaveState,
    child: SaveBookingForm(
      key: ObjectKey(form),
      form: form,
      errors: _errors,
      onConfirm: () => _confirm(() => _confirmBooking(form, save)),
    ),
  );

  Widget _oldBookingBody(
    SaveOldBookingFormController form,
    SaveOldBookingFormCubit save,
  ) => BlocListener<SaveOldBookingFormCubit, OrderSaveState>(
    key: ObjectKey(save),
    bloc: save,
    listener: _onSaveState,
    child: SaveOldBookingForm(
      key: ObjectKey(form),
      form: form,
      errors: _errors,
      onConfirm: () => _confirm(() => _confirmOldBooking(form, save)),
    ),
  );
}
