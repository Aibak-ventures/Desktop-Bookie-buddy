import 'dart:async';
import 'dart:developer';

import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/user_shop_entity/user_shop_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/service/domain/entities/service_entity/service_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/user_entity/user_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/apply_tax_switch.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_drop_down_field.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/common/widgets/dialogs/show_discard_dialog.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_time_picker.dart';
import 'package:bookie_buddy_web/core/common/widgets/zoomable_image_dialog.dart';
import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_request_entity/booking_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/booking_form/booking_type_enum.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/additional_charges_manager.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/advance_split_payment.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_date_calculator.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_form_validator.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_phone_populator.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_product_loader.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_search_rules.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_text_field_builder.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_validation_helper.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/fit_selected_measurements.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/payment_calculator.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/selected_products_manager.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_date_picker_field.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_document_upload_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_left_panel.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_notes_field.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_success_dialog.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_summary_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_time_picker_field.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_total_product_count_field.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/booking_two_panel_layout.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/product_filter_dialog.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/product_list_search_bar.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/product_search_overlay_popup.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/search_overlay_result_widget.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/service_selection_section.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/split_advance_payment_fields.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/summary_amount_row.dart';
import 'package:bookie_buddy_web/features/booking/presentation/new_booking/bloc/add_booking_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/new_booking/helpers/booking_request_builder.dart';
// Conditional import for web-specific code
import 'package:bookie_buddy_web/features/booking/presentation/new_booking/helpers/web_helper_stub.dart'
    if (dart.library.js_interop) '../helpers/web_helper_web.dart'
    as web_helper;
import 'package:bookie_buddy_web/features/booking/presentation/new_booking/widgets/new_booking_app_bar.dart';
import 'package:bookie_buddy_web/features/booking/presentation/new_booking/widgets/old_booking_content_widget.dart';
import 'package:bookie_buddy_web/features/client/presentation/bloc/client_cubit/client_cubit.dart';
import 'package:bookie_buddy_web/features/client/presentation/widgets/client_search_name_field.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/features/product/presentation/common/bloc/select_product_bloc/select_product_bloc.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/presentation/common/helpers/sales_split_payment.dart';
import 'package:bookie_buddy_web/features/shop/presentation/bloc/service_bloc/service_bloc.dart';
import 'package:bookie_buddy_web/features/staff/presentation/bloc/staff_search_cubit/staff_search_cubit.dart';
import 'package:bookie_buddy_web/features/staff/presentation/widgets/staff_search_name_field.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/utils/phone_number_utils.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

part '../widgets/booking_content_widget.dart';
part '../widgets/booking_date_section_widget.dart';
part '../widgets/product_search_helper.dart';
part '../widgets/sales_content_widget.dart';

class NewBookingScreen extends StatefulWidget {
  final VoidCallback? onClose;

  const NewBookingScreen({super.key, this.onClose});

  @override
  State<NewBookingScreen> createState() => NewBookingScreenState();
}

class NewBookingScreenState extends State<NewBookingScreen> {
  // Current selected tab
  BookingType selectedBookingType = BookingType.booking;

  bool get _hasSalesFeature =>
      context.read<UserCubit>().hasFeature(AppPremiumFeatures.sales);

  // Form key
  final _formKey = GlobalKey<FormState>();

  // Date controllers
  late DateTime pickupDate;
  late DateTime returnDate;
  DateTime? coolingPeriodDate;
  TimeOfDay? coolingPeriodTime;
  TimeOfDay? pickupTime;
  TimeOfDay? returnTime;

  // Client details controllers
  final clientNameController = TextEditingController();
  final clientPhone1Controller = TextEditingController();
  final clientPhone2Controller = TextEditingController();
  late final PhoneController _clientPhone1FieldController;
  late final PhoneController _clientPhone2FieldController;
  final clientAddressController = TextEditingController();
  final staffNameController = TextEditingController();
  int? selectedStaffId;
  int? selectedClientId;
  bool isSearchClientEnabled = false;
  // Payment controllers
  final advanceAmountController = TextEditingController();
  final securityAmountController = TextEditingController();
  final discountAmountController = TextEditingController();
  // Old booking only — a flat, already-calculated tax amount typed by the
  // user, not computed from the shop's live tax config.
  final taxAmountController = TextEditingController();
  AccountEntity? selectedAdvanceAccount;
  AccountEntity? selectedSecurityAccount;
  // Split advance payment — cash (reuses advanceAmountController) + bank/UPI,
  // each with its own filtered account selection.
  bool isAdvanceSplit = false;
  final splitBankAmountController = TextEditingController();
  AccountEntity? selectedAdvanceCashAccount;
  AccountEntity? selectedAdvanceBankAccount;

  /// Current advance split state, built fresh from the split controllers on
  /// every read — the single source of truth for validation, request
  /// building, and the payment summary.
  AdvanceSplitPayment get _advanceSplit => AdvanceSplitPayment(
    isSplit: isAdvanceSplit,
    cashAmount: advanceAmountController.text.trim().toIntOrNull() ?? 0,
    bankAmount: splitBankAmountController.text.trim().toIntOrNull() ?? 0,
    cashAccount: selectedAdvanceCashAccount,
    bankAccount: selectedAdvanceBankAccount,
  );

  /// Sales-mode reading of the same split state as [_advanceSplit]. Unlike
  /// booking's advance (a partial amount), a sale is always paid in full,
  /// so the two legs must always sum to the sale's payable total — kept in
  /// sync by [_autoBalanceSalesSplit] and cleared by
  /// [_handleSalesTotalMayHaveChanged] whenever that total actually moves.
  SalesSplitPayment get _salesSplit => SalesSplitPayment(
    isSplit: isAdvanceSplit,
    cashAmount: advanceAmountController.text.trim().toIntOrNull() ?? 0,
    bankAmount: splitBankAmountController.text.trim().toIntOrNull() ?? 0,
    cashAccount: selectedAdvanceCashAccount,
    bankAccount: selectedAdvanceBankAccount,
  );

  bool _isBalancingSalesSplit = false;
  int? _lastSalesTotal;

  int _salesPayableTotal() {
    final products = selectedProductsNotifier.value;
    final productTotal = products.fold<int>(
      0,
      (sum, p) => sum + (p.amount * p.quantity),
    );
    final discountInput =
        discountAmountController.text.trim().toIntOrNull() ?? 0;
    final discountAmount = isDiscountPercentage
        ? (productTotal * discountInput / 100).round()
        : discountInput;
    final taxSummary = _calculateTaxSummary(
      productTotal: productTotal.toDouble(),
      discountAmount: discountAmount.toDouble(),
    );
    final total =
        productTotal - discountAmount + taxSummary.additionalTaxAmount.round();
    return total > 0 ? total : 0;
  }

  /// Clears the sales split fields when the payable total actually changed
  /// (products or discount) — never on an event that didn't move it.
  void _handleSalesTotalMayHaveChanged() {
    if (selectedBookingType != BookingType.sales) return;
    final total = _salesPayableTotal();
    if (_lastSalesTotal != null &&
        _lastSalesTotal != total &&
        (advanceAmountController.text.isNotEmpty ||
            splitBankAmountController.text.isNotEmpty)) {
      advanceAmountController.clear();
      splitBankAmountController.clear();
    }
    _lastSalesTotal = total;
  }

  /// Auto-balances the sales split's other leg to `total - edited`,
  /// clamped to [0, total], guarding against listener feedback loops.
  void _autoBalanceSalesSplit(TextEditingController edited) {
    if (selectedBookingType != BookingType.sales || !isAdvanceSplit) return;
    if (_isBalancingSalesSplit) return;
    final total = _salesPayableTotal();
    final other = edited == advanceAmountController
        ? splitBankAmountController
        : advanceAmountController;
    final editedAmount = edited.text.trim().toIntOrNull() ?? 0;
    final clamped = editedAmount.clamp(0, total);
    _isBalancingSalesSplit = true;
    // Reclamp the edited field itself too — an out-of-range typed value
    // (e.g. exceeding the total) would otherwise leave the two legs
    // summing to something other than the total.
    if (clamped != editedAmount) edited.text = clamped.toString();
    other.text = (total - clamped).toString();
    _isBalancingSalesSplit = false;
  }

  void _onAdvanceAmountChangedForSalesBalance() =>
      _autoBalanceSalesSplit(advanceAmountController);

  void _onSplitBankAmountChangedForSalesBalance() =>
      _autoBalanceSalesSplit(splitBankAmountController);
  DeliveryStatus deliveryStatus = DeliveryStatus.booked;
  PurchaseMode purchaseMode = PurchaseMode.normal;
  bool isSecurityPaid = true;
  bool sendPdfToWhatsApp = false;
  bool isTaxApplied = true;
  bool decreaseStockForPastDate = false;
  bool isDiscountPercentage = false;
  final _discountTypeNotifier = ValueNotifier<bool>(false);

  // Products/Services
  final selectedProductsNotifier = ValueNotifier<List<ProductSelectedEntity>>(
    [],
  );

  // Additional charges
  final additionalChargesNotifier =
      ValueNotifier<List<AdditionalChargesEntity>>([]);

  // Documents
  final documentsNotifier = ValueNotifier<List<DocumentFileEntity>>([]);

  // Description
  final descriptionController = TextEditingController();

  int? selectedServiceId = -1; // Initialize to -1 for "All Services" as default
  final serviceSearchController = TextEditingController();

  // SelectProductBloc for inline search
  late SelectProductBloc _selectProductBloc;

  // Product loading coordinator — owns debouncer; replaces _loadProductsDebouncer
  late BookingProductLoader _productLoader;

  // Search overlay management
  final LayerLink _searchLayerLink = LayerLink();
  OverlayEntry? _searchOverlayEntry;
  bool _showAllProductsOnSearchFocus = false;
  final ScrollController _searchResultsScrollController = ScrollController();
  // Reactive overlay state — updated without rebuilding the OverlayEntry
  final _overlayProducts = ValueNotifier<List<ProductEntity>>([]);
  final _overlayIsLoading = ValueNotifier<bool>(false);

  // Product search filter state
  List<String> _searchTypes = ['Name', 'Category', 'Model', 'Color'];
  MainServiceType? _currentServiceType;
  final _selectedSearchTypeIndex = ValueNotifier<int>(0);
  final _priceRange = ValueNotifier<RangeValues>(const RangeValues(0, 50000));
  final _maxPriceNotifier = ValueNotifier<double>(50000);

  final _isPriceFilterEnabled = ValueNotifier<bool>(false);

  // New Fields for Redesign
  int coolingPeriodDays = 0; // Default to None (0 = same as return date)
  CoolingPeriodMode coolingPeriodMode =
      CoolingPeriodMode.after; // User-selected cooling period mode
  DateTime? _bookedDate; // Optional for old booking entries
  // Tracks whether the user explicitly picked a booked date, so pickup-date
  // changes stop auto-deriving it once they have taken over.
  bool _isBookedDateManuallySet = false;
  int _manualExtraRentalDays = 0; // Optional extra days added by user
  // Set once the booking/sale save succeeds, so confirmLeave() doesn't treat
  // the still-populated form fields as unsaved changes when onClose fires.
  bool _bookingSavedSuccessfully = false;

  /// Booked date as it should be sent to the API: mirrors mobile's rule —
  /// a booked date that isn't actually in the past (i.e. today or later)
  /// carries no meaningful information, so it's omitted.
  DateTime? get _bookedDateForSubmit {
    final bookedDate = _bookedDate;
    if (bookedDate == null) return null;
    return bookedDate.dateOnly.isBefore(DateTime.now().dateOnly)
        ? bookedDate
        : null;
  }

  /// Date the security deposit was paid. Only asked for when the booked date
  /// is in the past; it can't be before the booked date or after today.
  DateTime _securityPaidDate = DateTime.now();

  /// [_securityPaidDate] kept inside [booked date, today] — the booked date
  /// may have been changed after the paid date was picked.
  DateTime? get _effectiveSecurityPaidDate {
    final booked = _bookedDateForSubmit?.dateOnly;
    if (booked == null) return null;
    final today = DateTime.now().dateOnly;
    final paid = _securityPaidDate.dateOnly;
    if (paid.isBefore(booked)) return booked;
    return paid.isAfter(today) ? today : paid;
  }

  /// True when a manually-picked booked date has ended up later than the
  /// (subsequently lowered) pickup date — an invalid combination.
  bool get _isBookedDateAfterPickup =>
      _bookedDate != null &&
      pickupDate.dateOnly.isBefore(_bookedDate!.dateOnly);

  /// Returns true (and shows the error) if the booked date is invalid.
  bool _validateBookedDateAgainstPickup() {
    if (!_isBookedDateAfterPickup) return true;
    context.showSnackBar(
      'Pickup date cannot be before the booked date.',
      isError: true,
    );
    return false;
  }

  final runningKilometersController = TextEditingController();

  // Step state
  int _bookingStep = 0;
  String? _clientNameError;
  String? _staffNameError;
  String? _phoneError;
  String? _phone2Error;
  final startLocationController = TextEditingController();
  final pickupLocationController = TextEditingController();
  final destinationLocationController = TextEditingController();
  final totalProductCountController = TextEditingController();

  // Inline editing state (managed by ProductListTableWidget)
  final Map<int, FocusNode> _overlayItemFocusNodes = {};

  // UI Constants
  static const double _fieldSpacing = 8.0;

  // Focus nodes for client details navigation
  final _clientNameFocusNode = FocusNode();
  final _productSearchFocusNode = FocusNode();
  final _pickupDateFocusNode = FocusNode();
  final _pickupTimeFocusNode = FocusNode();
  final _returnDateFocusNode = FocusNode();
  final _returnTimeFocusNode = FocusNode();
  final _coolingPeriodFocusNode = FocusNode();
  final _clientPhone1FocusNode = FocusNode();
  final _clientPhone2FocusNode = FocusNode();
  final _clientAddressFocusNode = FocusNode();
  final _staffNameFocusNode = FocusNode();
  final _notesFocusNode = FocusNode();
  final _continueButtonFocusNode = FocusNode();
  final _advanceAmountFocusNode = FocusNode();
  final _securityAmountFocusNode = FocusNode();
  final _discountAmountFocusNode = FocusNode();
  final _confirmStepButtonFocusNode = FocusNode();

  /// Triggers auto-focus on a product's quantity field after adding from search
  final _focusOnProductQuantityKey = ValueNotifier<int?>(null);

  // Customization state
  bool showCustomization = false;

  late AddBookingCubit _addBookingCubit;

  // Tracks the shop this screen's state (selected products, staff, client,
  // etc.) belongs to, so a shop switch elsewhere in the app (the shop
  // switcher lives in the persistent sidebar and doesn't navigate away from
  // this screen) can be detected and the form cleared before anything
  // shop-A-scoped gets submitted under shop B.
  int? _currentShopId;
  StreamSubscription<UserEntity?>? _userCubitSubscription;

  void rebuild([VoidCallback? fn]) => setState(fn ?? () {});

  // Summary expansion state
  bool _isSummaryExpanded = false;

  @override
  void initState() {
    super.initState();
    pickupDate = DateTime.now();
    returnDate = DateTime.now().add(const Duration(days: 1));
    _clientPhone1FieldController = PhoneController(
      initialValue: PhoneNumber(isoCode: kDefaultPhoneIsoCode, nsn: ''),
    );
    _clientPhone2FieldController = PhoneController(
      initialValue: PhoneNumber(isoCode: kDefaultPhoneIsoCode, nsn: ''),
    );

    _addBookingCubit = getIt<AddBookingCubit>();

    // Track the active shop and react if it changes while this screen is
    // open — the shop switcher is reachable from the persistent sidebar
    // without navigating away, so nothing else guards against a stale,
    // other-shop selection being submitted under the new shop.
    final userCubit = context.read<UserCubit>();
    _currentShopId = userCubit.state?.shopDetails.id;
    _userCubitSubscription = userCubit.stream.listen(_onUserStateChanged);

    // Initialize SelectProductBloc
    _selectProductBloc = SelectProductBloc(
      getAvailableProducts: getIt(),
      getProducts: getIt(),
      searchAndFilterProducts: getIt(),
    );
    _productLoader = BookingProductLoader(
      selectProductBloc: _selectProductBloc,
    );

    // Add listener to client name controller to detect manual changes
    clientNameController.addListener(_onClientNameChanged);
    staffNameController.addListener(() {
      if (_staffNameError != null) setState(() => _staffNameError = null);
    });
    clientPhone1Controller.addListener(_onClientPhoneChanged);
    clientPhone2Controller.addListener(_onClientPhoneChanged);
    _searchResultsScrollController.addListener(_handleSearchOverlayScroll);

    // Sales split payment: auto-balance the two legs against each other,
    // and clear both whenever the payable total actually changes. No-ops
    // outside sales mode.
    advanceAmountController.addListener(_onAdvanceAmountChangedForSalesBalance);
    splitBankAmountController.addListener(
      _onSplitBankAmountChangedForSalesBalance,
    );
    selectedProductsNotifier.addListener(_handleSalesTotalMayHaveChanged);
    discountAmountController.addListener(_handleSalesTotalMayHaveChanged);

    // Set up web before unload listener to prevent accidental browser close
    if (kIsWeb) {
      web_helper.setupBeforeUnloadListener(() => hasUnsavedChanges());
    }

    // Load services and auto-select first one
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceBloc>().add(const ServiceEvent.loadServices());
      // Load staffs for staff search dropdown
      context.read<StaffSearchCubit>().clearSelectedStaff();
      staffNameController.clear();
      context.read<StaffSearchCubit>().getAllStaffs();

      // Initialize cooling period based on shop settings (TC-01-03)
      _initializeCoolingPeriod();

      // Load available products after cooling period is set (use next frame to ensure state is updated)
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          _loadProductsForService(selectedServiceId);
        }
      });
    });
  }

  @override
  void dispose() {
    _userCubitSubscription?.cancel();
    if (kIsWeb) web_helper.removeBeforeUnloadListener();
    _removeSearchOverlay();
    clientNameController.removeListener(_onClientNameChanged);
    clientPhone1Controller.removeListener(_onClientPhoneChanged);
    clientPhone2Controller.removeListener(_onClientPhoneChanged);
    _searchResultsScrollController.removeListener(_handleSearchOverlayScroll);
    advanceAmountController.removeListener(
      _onAdvanceAmountChangedForSalesBalance,
    );
    splitBankAmountController.removeListener(
      _onSplitBankAmountChangedForSalesBalance,
    );
    selectedProductsNotifier.removeListener(_handleSalesTotalMayHaveChanged);
    discountAmountController.removeListener(_handleSalesTotalMayHaveChanged);
    for (final f in _overlayItemFocusNodes.values) f.dispose();
    for (final d in <ChangeNotifier>[
      clientNameController,
      clientPhone1Controller,
      clientPhone2Controller,
      clientAddressController,
      startLocationController,
      pickupLocationController,
      destinationLocationController,
      totalProductCountController,
      staffNameController,
      advanceAmountController,
      securityAmountController,
      splitBankAmountController,
      discountAmountController,
      taxAmountController,
      descriptionController,
      serviceSearchController,
      runningKilometersController,
      _clientNameFocusNode,
      _productSearchFocusNode,
      _pickupDateFocusNode,
      _pickupTimeFocusNode,
      _returnDateFocusNode,
      _returnTimeFocusNode,
      _coolingPeriodFocusNode,
      _clientPhone1FocusNode,
      _clientPhone2FocusNode,
      _clientAddressFocusNode,
      _staffNameFocusNode,
      _notesFocusNode,
      _continueButtonFocusNode,
      _advanceAmountFocusNode,
      _securityAmountFocusNode,
      _discountAmountFocusNode,
      _confirmStepButtonFocusNode,
      selectedProductsNotifier,
      additionalChargesNotifier,
      documentsNotifier,
      _selectedSearchTypeIndex,
      _priceRange,
      _maxPriceNotifier,
      _isPriceFilterEnabled,
      _overlayProducts,
      _overlayIsLoading,
      _discountTypeNotifier,
      _searchResultsScrollController,
      _focusOnProductQuantityKey,
    ])
      d.dispose();
    _clientPhone1FieldController.dispose();
    _clientPhone2FieldController.dispose();
    _selectProductBloc.close();
    _addBookingCubit.close();
    super.dispose();
  }

  String? _buildDescriptionWithPaymentSummary() {
    final description = descriptionController.text.trim();
    return description.isEmpty ? null : description;
  }

  bool hasUnsavedChanges() {
    final anyText = [
      clientNameController,
      clientPhone1Controller,
      clientPhone2Controller,
      clientAddressController,
      advanceAmountController,
      splitBankAmountController,
      securityAmountController,
      discountAmountController,
      taxAmountController,
      descriptionController,
      runningKilometersController,
      staffNameController,
    ].any((c) => c.text.trim().isNotEmpty);
    return _manualExtraRentalDays > 0 ||
        anyText ||
        selectedProductsNotifier.value.isNotEmpty ||
        additionalChargesNotifier.value.isNotEmpty ||
        documentsNotifier.value.isNotEmpty;
  }

  void _closeScreen() =>
      widget.onClose != null ? widget.onClose!() : Navigator.of(context).pop();

  /// Called by an ancestor (the shell) before navigating away from this
  /// screen. Owns the unsaved-changes check and discard dialog itself,
  /// rather than exposing [hasUnsavedChanges] for the ancestor to act on.
  Future<bool> confirmLeave() async {
    // A successful save still leaves the form fields populated, so skip the
    // unsaved-changes check when `onClose` is firing because the booking
    // was just saved rather than because the user is navigating away.
    if (_bookingSavedSuccessfully) return true;
    if (!hasUnsavedChanges()) return true;
    final shouldDiscard = await showDiscardDialog(context);
    return shouldDiscard ?? false;
  }

  Future<void> _handleBackNavigation() async {
    _removeSearchOverlay();
    if (hasUnsavedChanges()) {
      final shouldDiscard = await showDiscardDialog(context);
      if (shouldDiscard == true && mounted) _closeScreen();
    } else {
      _closeScreen();
    }
  }

  Future<void> _handleTabSwitch(BookingType newType) async {
    // print('Switching tab to $newType');
    if (selectedBookingType == newType) return;

    // Close search overlay if open to prevent UI conflict
    _removeSearchOverlay();

    if (hasUnsavedChanges()) {
      final shouldDiscard = await showDiscardDialog(context);
      if (shouldDiscard == true) {
        _resetForm();
        setState(() => selectedBookingType = newType);
        _loadProductsForService(selectedServiceId);
      }
    } else {
      setState(() => selectedBookingType = newType);
      _loadProductsForService(selectedServiceId);
    }
  }

  void _resetForm() {
    clientNameController.clear();
    clientPhone1Controller.clear();
    clientPhone2Controller.clear();
    clientAddressController.clear();
    staffNameController.clear();
    selectedStaffId = null;
    selectedClientId = null;
    _bookedDate = null;
    _isBookedDateManuallySet = false;
    _manualExtraRentalDays = 0;
    advanceAmountController.clear();
    securityAmountController.clear();
    isSecurityPaid = true;
    isTaxApplied = true;
    _securityPaidDate = DateTime.now();
    isAdvanceSplit = false;
    splitBankAmountController.clear();
    selectedAdvanceCashAccount = null;
    selectedAdvanceBankAccount = null;
    discountAmountController.clear();
    taxAmountController.clear();
    descriptionController.clear();
    selectedProductsNotifier.value = [];
    additionalChargesNotifier.value = [];
    documentsNotifier.value = [];
    serviceSearchController.clear();
    context.read<StaffSearchCubit>().clearSelectedStaff();
    context.read<ClientCubit>().clearSelected();
  }

  /// Reacts to the active shop changing while this screen is mounted (the
  /// shop switcher in the sidebar doesn't navigate away from here). Clears
  /// the form — selected products, staff, client, everything — since all of
  /// it is scoped to the shop that was active when it was picked, and
  /// reloads shop-scoped lists (services, staff, products) for the new shop.
  void _onUserStateChanged(UserEntity? user) {
    if (!mounted) return;
    final newShopId = user?.shopDetails.id;
    if (newShopId == null || newShopId == _currentShopId) return;

    final hadUnsavedChanges = hasUnsavedChanges();
    _currentShopId = newShopId;

    setState(() {
      _resetForm();
      selectedServiceId = -1;
    });

    context.read<ServiceBloc>().add(const ServiceEvent.loadServices());
    context.read<StaffSearchCubit>().getAllStaffs();
    _initializeCoolingPeriod();
    _loadProductsForService(selectedServiceId);

    if (hadUnsavedChanges) {
      context.showSnackBar(
        'Shop switched — the booking form was cleared to avoid mixing products between shops.',
      );
    }
  }

  /// Listener for client name changes to detect manual editing
  void _onClientNameChanged() {
    // Clear validation error when user types
    if (_clientNameError != null &&
        clientNameController.text.trim().isNotEmpty) {
      setState(() {
        _clientNameError = null;
      });
    }

    // Get the current selected client from the cubit
    final selectedClient = context.read<ClientCubit>().state.selectedClient;

    // If a client is selected but the name has been manually changed
    if (selectedClient != null && selectedClientId != null) {
      final currentName = clientNameController.text.trim();
      final selectedClientName = selectedClient.name.trim();

      // If the names don't match, user has manually edited - treat as new client
      if (currentName != selectedClientName) {
        setState(() {
          selectedClientId = null;
        });
        // Clear the selected client in the cubit
        context.read<ClientCubit>().clearSelected();
      }
    }
  }

  /// Listener for phone changes to detect manual editing
  void _onClientPhoneChanged() {
    // Clear validation errors when user types
    if (_phoneError != null && clientPhone1Controller.text.trim().isNotEmpty) {
      setState(() {
        _phoneError = null;
      });
    }
    if (_phone2Error != null) {
      setState(() {
        _phone2Error = null;
      });
    }

    // Get the current selected client from the cubit
    final selectedClient = context.read<ClientCubit>().state.selectedClient;

    // If a client is selected but phone has been manually changed
    if (selectedClient != null && selectedClientId != null) {
      final currentPhone1 = clientPhone1Controller.text.trim();
      final currentPhone2 = clientPhone2Controller.text.trim();
      final selectedPhone1 = extractPhoneFromE164(selectedClient.phone1);
      final selectedPhone2 = extractPhoneFromE164(selectedClient.phone2);

      // If phones don't match, user has manually edited - treat as new client
      if (currentPhone1 != selectedPhone1 || currentPhone2 != selectedPhone2) {
        setState(() {
          selectedClientId = null;
        });
        // Clear the selected client in the cubit
        context.read<ClientCubit>().clearSelected();
      }
    }
  }

  /// Validates client details and continues to next step if valid
  void _validateAndContinue() {
    setState(() {
      _clientNameError = null;
      _phoneError = null;
      _staffNameError = null;
    });

    final productResult = BookingFormValidator.validateProductSelection(
      selectedProductsNotifier.value,
    );
    if (!productResult.isValid) {
      context.showSnackBar(productResult.errors.first, isError: true);
      return;
    }

    final staffState = context.read<StaffSearchCubit>().state;
    final selectedStaff = staffState.selectedStaff;

    final clientResult = BookingFormValidator.validateClientDetails(
      clientName: clientNameController.text,
      phone1: clientPhone1Controller.text,
      phone2: clientPhone2Controller.text,
      address: clientAddressController.text,
      documentsCount: documentsNotifier.value.length,
      selectedStaffId: selectedStaff?.id,
      staffName: staffNameController.text,
      isSalesMode: selectedBookingType == BookingType.sales,
    );

    if (clientResult.isValid) {
      _removeSearchOverlay();
      setState(() => _bookingStep = 1);
      // Drop focus into the (optional) payment step so the user can either type
      // amounts and Enter through to Confirm, or arrow straight down to it.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _advanceAmountFocusNode.requestFocus();
      });
    } else {
      setState(() {
        _clientNameError = clientResult.fieldErrors['clientName'];
        _phoneError = clientResult.fieldErrors['phone1'];
        _phone2Error = clientResult.fieldErrors['phone2'];
        _staffNameError = clientResult.fieldErrors['staff'];
      });
      BookingValidationHelper.showValidationErrors(context, clientResult);
    }
  }

  int _calculateRentalDays() => PaymentCalculator.calculateRentalDays(
    pickupDate: pickupDate,
    returnDate: returnDate,
    pickupTime: pickupTime,
    returnTime: returnTime,
  );

  int _getEffectiveRentalDays() => PaymentCalculator.getEffectiveRentalDays(
    baseDays: _calculateRentalDays(),
    manualExtraRentalDays: _manualExtraRentalDays,
  );

  int _getDaysMultiplierForProduct(ProductSelectedEntity product) =>
      PaymentCalculator.getDaysMultiplierForProduct(
        product: product,
        bookingType: selectedBookingType,
        effectiveRentalDays: _getEffectiveRentalDays(),
      );

  void _incrementRentalDays() {
    setState(() {
      _manualExtraRentalDays += 1;
    });
  }

  void _decrementRentalDays() {
    if (_manualExtraRentalDays == 0) return;
    setState(() {
      _manualExtraRentalDays -= 1;
    });
  }

  int _calculateBookingTotalPayable() {
    final discountInput =
        discountAmountController.text.trim().toIntOrNull() ?? 0;
    final products = selectedProductsNotifier.value;
    final additionalCharges = additionalChargesNotifier.value;
    final effectiveRentalDays = _getEffectiveRentalDays();
    final productTotal = PaymentCalculator.calculateProductTotal(
      selectedProducts: products,
      bookingType: selectedBookingType,
      effectiveRentalDays: effectiveRentalDays,
    );
    final additionalTotal = PaymentCalculator.calculateAdditionalChargesTotal(
      additionalCharges,
    );
    // Mirror BookingAmountSummary's own math so this gate never rejects an
    // amount the summary card itself shows as payable.
    final actualDiscount = PaymentCalculator.resolveDiscountAmount(
      isDiscountPercentage: isDiscountPercentage,
      discountInput: discountInput,
      productTotal: productTotal,
      additionalTotal: additionalTotal,
    );
    final taxSummary = _calculateTaxSummary(
      productTotal: productTotal.toDouble(),
      additionalCharges: additionalTotal.toDouble(),
      discountAmount: actualDiscount.toDouble(),
    );
    return PaymentCalculator.calculateBookingTotalPayable(
      selectedProducts: products,
      additionalCharges: additionalCharges,
      discountAmount: discountInput,
      isDiscountPercentage: isDiscountPercentage,
      bookingType: selectedBookingType,
      effectiveRentalDays: effectiveRentalDays,
      additionalTaxAmount: taxSummary.additionalTaxAmount,
    );
  }

  int _getDiscountProductBase() {
    return PaymentCalculator.getDiscountProductBase(
      selectedProducts: selectedProductsNotifier.value,
      additionalCharges: additionalChargesNotifier.value,
      bookingType: selectedBookingType,
      effectiveRentalDays: _getEffectiveRentalDays(),
    );
  }

  void _loadProductsForService(int? serviceId) {
    _productLoader.load(
      bookingType: selectedBookingType,
      selectedServiceId: serviceId,
      pickupDate: pickupDate,
      returnDate: returnDate,
      pickupTime: pickupTime,
      returnTime: returnTime,
      coolingPeriodDays: coolingPeriodDays,
      coolingPeriodMode: coolingPeriodMode,
      context: context,
      selectedProductsNotifier: selectedProductsNotifier,
    );
  }

  /// Helper method to check if current pickup date (sale date) is in the past
  bool _isPastDate() {
    final today = DateTime.now().dateOnly;
    return pickupDate.dateOnly.isBefore(today);
  }

  void _handleAddBookingState(BuildContext context, AddBookingState state) {
    state.when(
      initial: () {},
      loading: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(child: CircularProgressIndicator()),
        );
      },
      success: (id, type) {
        if (Navigator.of(context).canPop()) Navigator.of(context).pop();
        _showBookingResult(id, type);
      },
      error: (message) {
        if (Navigator.of(context).canPop()) Navigator.of(context).pop();
        context.showSnackBar(message, isError: true);
        log('Error: $message');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocProvider.value(
      value: _addBookingCubit,
      child: BlocListener<AddBookingCubit, AddBookingState>(
        listener: _handleAddBookingState,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            await _handleBackNavigation();
          },
          child: Container(
            color: const Color(0xFFF5F6FA),
            height: screenHeight,
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // New app bar with tabs and shop selector
                  NewBookingAppBar(
                    selectedTab: selectedBookingType.toTabType(),
                    onTabChanged: (tabType) {
                      _handleTabSwitch(tabType.toBookingType());
                    },
                    onBack: _handleBackNavigation,
                    showSalesTab: _hasSalesFeature,
                  ),
                  // Main content - no scrolling
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: _buildMainContent(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    if (selectedBookingType == BookingType.customWork) {
      return Container(child: Center(child: Text('Custom Work - Coming Soon')));
    }
    if (selectedBookingType == BookingType.oldBooking) {
      return OldBookingContentWidget(
        dateSection: _buildDateSelectionSection(),
        serviceSection: _buildServiceSelectionSection(),
        staffNameController: staffNameController,
        staffNameError: _staffNameError,
        clientNameController: clientNameController,
        phone1FieldController: _clientPhone1FieldController,
        phone2FieldController: _clientPhone2FieldController,
        clientPhone1Controller: clientPhone1Controller,
        clientPhone2Controller: clientPhone2Controller,
        clientAddressController: clientAddressController,
        descriptionController: descriptionController,
        discountController: discountAmountController,
        taxController: taxAmountController,
        selectedAdvanceAccount: selectedAdvanceAccount,
        onAdvanceAccountChanged: (account) =>
            rebuild(() => selectedAdvanceAccount = account),
        selectedProductsNotifier: selectedProductsNotifier,
        clientNameError: _clientNameError,
        onClientIdChanged: (id) => setState(() => selectedClientId = id),
        onCachePhoneE164: cachePhoneE164,
        getDaysMultiplier: _getDaysMultiplierForProduct,
        onConfirm: _handleConfirmOldBooking,
      );
    }
    // Same UI for both booking and sales
    return _buildBookingContent();
  }

  void _handleConfirmOldBooking() {
    final products = selectedProductsNotifier.value;

    if (products.isEmpty) {
      context.showSnackBar('Please select at least one item', isError: true);
      return;
    }

    if (clientNameController.text.trim().isEmpty) {
      setState(() => _clientNameError = 'Please enter client name');
      context.showSnackBar('Please enter client name', isError: true);
      return;
    }

    if (selectedAdvanceAccount == null) {
      context.showSnackBar('Please select a payment option', isError: true);
      return;
    }

    if (!_validateBookedDateAgainstPickup()) {
      return;
    }

    // Typed-but-unpicked staff text is invalid; an empty field is fine.
    final staffText = staffNameController.text.trim();
    final selectedStaff = context.read<StaffSearchCubit>().state.selectedStaff;
    if (staffText.isNotEmpty &&
        (selectedStaff == null || selectedStaff.name != staffText)) {
      setState(() => _staffNameError = 'Select a staff from the list');
      return;
    }
    if (_staffNameError != null) setState(() => _staffNameError = null);

    _addBookingCubit.submitOldBooking(_buildOldBookingRequest());
  }

  BookingRequestEntity _buildOldBookingRequest() {
    return BookingRequestBuilder.buildOldBookingRequest(
      products: selectedProductsNotifier.value,
      bookingType: selectedBookingType,
      effectiveRentalDays: _getEffectiveRentalDays(),
      selectedClientId: selectedClientId,
      clientName: clientNameController.text.trim(),
      phone1Raw: clientPhone1Controller.text.trim(),
      phone2Raw: clientPhone2Controller.text.trim(),
      address: clientAddressController.text.trim(),
      bookedDate: _bookedDateForSubmit,
      pickupDate: pickupDate,
      returnDate: returnDate,
      description: _buildDescriptionWithPaymentSummary(),
      advanceAccountId: selectedAdvanceAccount?.id,
      discountAmount: discountAmountController.text.trim().toIntOrNull(),
      taxAmount: taxAmountController.text.trim().toIntOrNull(),
      staffId: staffNameController.text.trim().isEmpty
          ? null
          : context.read<StaffSearchCubit>().state.selectedStaff?.id,
    );
  }

  void _showTimeError(String message) {
    context.showSnackBar(message, isError: true);
  }

  /// Helper: Initialize cooling period on first load based on shop settings
  /// Implements TC-01 through TC-03
  void _initializeCoolingPeriod() {
    final userCubit = context.read<UserCubit>();
    final coolingDuration =
        userCubit.state?.shopSettings.coolingPeriodDuration ?? 0;
    final coolingMode =
        userCubit.state?.shopSettings.coolingPeriodMode ??
        CoolingPeriodMode.after;

    setState(() {
      coolingPeriodDays = coolingDuration;
      coolingPeriodMode = coolingMode;
      _updateCoolingPeriod();
    });
  }

  void _updateCoolingPeriod() {
    coolingPeriodDate = BookingDateCalculator.coolingPeriodDate(
      pickupDate: pickupDate,
      returnDate: returnDate,
      mode: coolingPeriodMode,
      coolingDays: coolingPeriodDays,
    );
  }

  void _onNavigateToClientDetails() {
    _clientNameFocusNode.requestFocus();
  }

  /// User typed a client name without picking a suggestion → go to phone field.
  void _onClientNameSubmitted() {
    _clientPhone1FocusNode.requestFocus();
  }

  /// User picked an existing client from the list. Phone numbers are auto-filled
  /// by the ClientCubit listener, so skip them: focus the place field if it's
  /// still empty, otherwise jump straight to the staff field.
  void _onClientPickedFromList() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (clientAddressController.text.trim().isEmpty) {
        _clientAddressFocusNode.requestFocus();
      } else {
        _staffNameFocusNode.requestFocus();
      }
    });
  }

  Widget _buildServiceSelectionSection() {
    return ServiceSelectionSection(
      selectedProductsNotifier: selectedProductsNotifier,
      searchBar: _buildProductSearchBar(),
      selectedBookingType: selectedBookingType,
      effectiveRentalDays: _getEffectiveRentalDays(),
      manualExtraRentalDays: _manualExtraRentalDays,
      clientNameFocusNode: _clientNameFocusNode,
      onIncrementRentalDays: _incrementRentalDays,
      onDecrementRentalDays: _decrementRentalDays,
      focusTargetProductKey: _focusOnProductQuantityKey,
      onNavigateToClientDetails: _onNavigateToClientDetails,
    );
  }

  double get getAccountSelectionFieldWidth => context.screenWidth * 0.25;

  Widget _buildPaymentMethodSection({String label = 'Payment Option'}) {
    return AccountSelectionField(
      selectedAccount: selectedAdvanceAccount,
      onChanged: (account) => setState(() => selectedAdvanceAccount = account),
      label: label,
    );
  }

  bool get _showTaxSwitch =>
      selectedBookingType != BookingType.oldBooking &&
      (context.read<UserCubit>().state?.shopDetails.hasEnabledTax ?? false);

  void _onTaxAppliedChanged(bool value) {
    rebuild(() => isTaxApplied = value);
    _handleSalesTotalMayHaveChanged();
  }

  TaxSummaryEntity _calculateTaxSummary({
    double productTotal = 0,
    double additionalCharges = 0,
    double securityAmount = 0,
    double discountAmount = 0,
  }) {
    if (!isTaxApplied) {
      return const TaxSummaryEntity(
        appliedTaxes: [],
        additionalTaxAmount: 0,
        includedTaxAmount: 0,
      );
    }
    return context.read<UserCubit>().state!.shopDetails.calculateTaxSummary(
      productTotal: productTotal,
      additionalCharges: additionalCharges,
      securityAmount: securityAmount,
      discountAmount: discountAmount,
    );
  }

  Widget _buildSummarySection() {
    return BookingSummarySection(
      selectedProductsNotifier: selectedProductsNotifier,
      additionalChargesNotifier: additionalChargesNotifier,
      advanceAmountController: advanceAmountController,
      splitBankAmountController: splitBankAmountController,
      isAdvanceSplit: isAdvanceSplit,
      discountAmountController: discountAmountController,
      isDiscountPercentage: _discountTypeNotifier,
      securityAmountController: securityAmountController,
      securityMethodLabel: selectedSecurityAccount?.accountName ?? 'Cash',
      isSecurityPaid: isSecurityPaid,
      isSales: selectedBookingType == BookingType.sales,
      calculateRentalDays: _getEffectiveRentalDays,
      calculateTaxSummary: _calculateTaxSummary,
      advanceLabel: 'Advance',
      onShowCustomization: () {
        SelectedMeasurementsFit.apply(selectedProductsNotifier);
        setState(() => showCustomization = true);
      },
      onConfirm: _handleConfirmBooking,
      confirmLabel: selectedBookingType == BookingType.sales
          ? 'Confirm Sales'
          : 'Confirm Booking',
      confirmButtonFocusNode: _confirmStepButtonFocusNode,
    );
  }

  Widget _buildSummaryRow(
    String label,
    int amount, {
    Color? valueColor,
    bool isBold = false,
    bool isNegative = false,
  }) => SummaryAmountRow(
    label,
    amount,
    valueColor: valueColor,
    isBold: isBold,
    isNegative: isNegative,
  );

  // Actions

  void _addAdditionalCharge() => AdditionalChargesManager.showAddChargeDialog(
    context,
    additionalChargesNotifier,
  );

  void _removeCharge(AdditionalChargesEntity charge) =>
      AdditionalChargesManager.removeCharge(charge, additionalChargesNotifier);

  void _handleConfirmBooking() {
    SelectedMeasurementsFit.apply(selectedProductsNotifier);

    if (!_formKey.currentState!.validate()) {
      context.showSnackBar('Please fill all required fields', isError: true);
      return;
    }

    final products = selectedProductsNotifier.value;

    final productResult = BookingFormValidator.validateProductSelection(
      products,
    );
    if (!productResult.isValid) {
      context.showSnackBar(productResult.errors.first, isError: true);
      return;
    }

    final advanceSplit = _advanceSplit;

    final paymentResult = BookingFormValidator.validatePayment(
      bookingType: selectedBookingType,
      advanceAmount: advanceSplit.total,
      securityAmount: securityAmountController.text.trim().toIntOrNull() ?? 0,
      totalPayable: _calculateBookingTotalPayable(),
      advanceAccount: selectedAdvanceAccount,
      securityAccount: selectedSecurityAccount,
      isSecurityPaid: isSecurityPaid,
      advanceSplit: advanceSplit,
    );
    if (!paymentResult.isValid) {
      context.showSnackBar(paymentResult.errors.first, isError: true);
      return;
    }

    if (selectedBookingType != BookingType.sales &&
        !_validateBookedDateAgainstPickup()) {
      return;
    }

    if (selectedBookingType == BookingType.sales) {
      _addBookingCubit.submitSale(_buildSalesRequest());
    } else {
      _addBookingCubit.submitBooking(
        _buildBookingRequest(),
        documents: documentsNotifier.value.isEmpty
            ? null
            : List<DocumentFileEntity>.from(documentsNotifier.value),
      );
    }
  }

  void _showBookingResult(int? id, BookingType type) {
    if (!mounted) return;
    _bookingSavedSuccessfully = true;
    if (type == BookingType.oldBooking) {
      staffNameController.clear();
      selectedStaffId = null;
      context.read<StaffSearchCubit>().clearSelectedStaff();
    }
    if (id != null && id > 0) {
      showBookingSuccessDialog(
        context: context,
        id: id,
        type: type,
        sendPdfToWhatsApp: sendPdfToWhatsApp,
        isMounted: () => mounted,
        onClose: widget.onClose,
      );
    } else {
      context.showSnackBar(
        type == BookingType.oldBooking
            ? 'Old booking saved successfully!'
            : type == BookingType.sales
            ? 'Sale created successfully!'
            : 'Booking created successfully!',
      );
      _closeScreen();
    }
  }

  /// Total product count is only collected when a jewellery product is
  /// selected (mirrors the mobile app's `hasTotalProductCount`).
  bool get _hasTotalProductCountProducts => selectedProductsNotifier.value
      .hasServiceType((t) => t.hasTotalProductCount);

  BookingRequestEntity _buildBookingRequest() {
    final staffState = context.read<StaffSearchCubit>().state;
    return BookingRequestBuilder.buildBookingRequest(
      products: selectedProductsNotifier.value,
      additionalCharges: additionalChargesNotifier.value,
      bookingType: selectedBookingType,
      effectiveRentalDays: _getEffectiveRentalDays(),
      runningKm: runningKilometersController.text.trim(),
      discountInput: discountAmountController.text.trim().toIntOrNull() ?? 0,
      isDiscountPercentage: isDiscountPercentage,
      staffId: staffState.selectedStaff?.id,
      selectedClientId: selectedClientId,
      clientName: clientNameController.text.trim(),
      phone1Raw: clientPhone1Controller.text.trim(),
      phone2Raw: clientPhone2Controller.text.trim(),
      address: clientAddressController.text.trim(),
      locationStart: startLocationController.text.trim(),
      locationFrom: pickupLocationController.text.trim(),
      locationTo: destinationLocationController.text.trim(),
      totalProductCount: _hasTotalProductCountProducts
          ? totalProductCountController.text.trim()
          : '',
      coolingPeriodDays: coolingPeriodDays,
      coolingPeriodMode: coolingPeriodMode,
      pickupDate: pickupDate,
      returnDate: returnDate,
      bookedDate: _bookedDateForSubmit,
      securityAmount: securityAmountController.text.trim().toIntOrNull(),
      isSecurityPaid: isSecurityPaid,
      securityPaidDate: _effectiveSecurityPaidDate,
      securityAccountId: selectedSecurityAccount?.id,
      advanceAccount: selectedAdvanceAccount,
      advanceSplit: _advanceSplit,
      deliveryStatus: deliveryStatus,
      description: _buildDescriptionWithPaymentSummary(),
      pickupTime: pickupTime,
      returnTime: returnTime,
      sendPdfToWhatsApp: sendPdfToWhatsApp,
      isTaxApplied: _showTaxSwitch ? isTaxApplied : null,
      purchaseMode: purchaseMode,
    );
  }

  SalesRequestEntity _buildSalesRequest() {
    final staffState = context.read<StaffSearchCubit>().state;
    return BookingRequestBuilder.buildSalesRequest(
      products: selectedProductsNotifier.value,
      discountInput: discountAmountController.text.trim().toIntOrNull() ?? 0,
      isDiscountPercentage: isDiscountPercentage,
      staffId: staffState.selectedStaff?.id,
      clientPhone: clientPhone1Controller.text.trim(),
      clientAddress: clientAddressController.text.trim(),
      saleDate: pickupDate,
      description: _buildDescriptionWithPaymentSummary(),
      sendInvoice: sendPdfToWhatsApp,
      account: selectedAdvanceAccount,
      salesSplit: _salesSplit,
      decreaseStockForPastDate: decreaseStockForPastDate,
      isPastDate: _isPastDate(),
      isTaxApplied: _showTaxSwitch ? isTaxApplied : null,
    );
  }
}
