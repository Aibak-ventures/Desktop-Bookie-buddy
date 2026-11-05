part of '../pages/edit_new_booking_screen.dart';

extension EditBookingChangeDetector on EditNewBookingScreenState {
  /// Returns true when any field on the form differs from its original value.
  bool _hasAnyFormChanges() {
    if (_haveDatesChanged()) return true;
    if (_hasClientChanged()) return true;
    if (_hasStaffChanged()) return true;
    if (_haveAmountsChanged()) return true;
    if (_hasRunningKmChanged()) return true;
    if (_hasTotalProductCountChanged()) return true;
    if (_haveLocationsChanged()) return true;
    if (_hasDeliveryStatusChanged()) return true;
    if (_hasPurchaseModeChanged()) return true;
    if (_haveAdditionalChargesChanged()) return true;
    if (_haveProductsChanged()) return true;
    if (_haveDocumentsChanged()) return true;
    if (_hasDescriptionChanged()) return true;
    return false;
  }
  // ---------------------------------------------------------------------------
  // Unsaved-changes guard
  // ---------------------------------------------------------------------------

  bool hasUnsavedChanges() {
    if (selectedProductsNotifier.value.isNotEmpty) return true;
    if (clientNameController.text.trim().isNotEmpty) return true;
    if (clientPhone1Controller.text.trim().isNotEmpty) return true;
    if (clientPhone2Controller.text.trim().isNotEmpty) return true;
    if (clientAddressController.text.trim().isNotEmpty) return true;
    if (advanceAmountController.text.trim().isNotEmpty) return true;
    if (securityAmountController.text.trim().isNotEmpty) return true;
    if (discountAmountController.text.trim().isNotEmpty) return true;
    if (additionalChargesNotifier.value.isNotEmpty) return true;
    if (documentsNotifier.value.isNotEmpty) return true;
    if (descriptionController.text.trim().isNotEmpty) return true;
    if (_hasRunningKmChanged()) return true;
    if (_hasDeliveryStatusChanged()) return true;
    if (_hasPurchaseModeChanged()) return true;
    if (isSecurityPaid != (_originalIsSecurityPaid ?? true)) return true;
    if (_isSecurityPaidDateEdited) return true;
    return false;
  }

  // ---------------------------------------------------------------------------
  // Field-level change predicates (used by _buildPartialUpdateRequest)
  // ---------------------------------------------------------------------------

  bool _haveDatesChanged() {
    if (_originalBooking == null) return true;

    final currentPickupDate = pickupDate.format().appendTimeToDate(
      time: pickupTime,
    );
    final currentReturnDate = returnDate.format().appendTimeToDate(
      time: returnTime,
    );
    final _originalPickupDateStr = _originalPickupDate
        ?.format()
        .appendTimeToDate(time: _originalPickupTime);
    final _originalReturnDateStr = _originalReturnDate
        ?.format()
        .appendTimeToDate(time: _originalReturnTime);

    return currentPickupDate != _originalPickupDateStr ||
        currentReturnDate != _originalReturnDateStr;
  }

  bool _hasClientChanged() {
    if (_originalBooking == null) return true;

    final currentClientName = clientNameController.text.trim();
    final currentClientPhone1 = clientPhone1Controller.text.trim();
    final currentClientPhone2 = clientPhone2Controller.text.trim();
    final currentClientAddress = clientAddressController.text.trim();

    final currentPhone1E164 = currentClientPhone1.isNotEmpty
        ? toPhone1E164(currentClientPhone1)
        : null;
    final currentPhone2E164 = currentClientPhone2.isNotEmpty
        ? toPhone1E164(currentClientPhone2)
        : null;

    return currentClientName != (_originalClientName ?? '') ||
        currentClientPhone1 != (_originalClientPhone1 ?? '') ||
        (currentClientPhone2.isNotEmpty &&
            currentClientPhone2 != (_originalClientPhone2 ?? '')) ||
        currentPhone1E164 != __originalClientPhone1E164 ||
        currentPhone2E164 != __originalClientPhone2E164 ||
        currentClientAddress != (_originalClientAddress ?? '');
  }

  /// Reads directly from StaffSearchCubit to avoid listener-timing issues.
  bool _hasStaffChanged() {
    if (_originalBooking == null) return true;
    final currentStaffId = context
        .read<StaffSearchCubit>()
        .state
        .selectedStaff
        ?.id;
    return currentStaffId != _originalStaffId;
  }

  bool _haveAmountsChanged() {
    if (_originalBooking == null) return true;

    final currentSecurity =
        securityAmountController.text.trim().toIntOrNull() ?? 0;
    final discountInput =
        discountAmountController.text.trim().toIntOrNull() ?? 0;
    final productBase = _getDiscountProductBase();
    final currentDiscount = isDiscountPercentage && productBase > 0
        ? (productBase * discountInput / 100).round()
        : discountInput;

    return currentSecurity != (_originalSecurityAmount ?? 0) ||
        currentDiscount != (_originalDiscountAmount ?? 0) ||
        isSecurityPaid != (_originalIsSecurityPaid ?? true) ||
        _isSecurityPaidDateEdited;
  }

  /// Whether the security paid date field applies: booked date and the
  /// latest allowed date (today or first refund/deduction) differ.
  bool get _canEditSecurityPaidDate =>
      _originalBooking?.canEditSecurityPaidDate() ?? false;

  bool get _isSecurityDepositEntered =>
      (int.tryParse(securityAmountController.text.trim()) ?? 0) > 0;

  /// Whether the security paid date differs from the saved (clamped) one.
  /// Only meaningful while the field is shown and the deposit is paid.
  bool get _isSecurityPaidDateEdited {
    final booking = _originalBooking;
    if (booking == null ||
        !_canEditSecurityPaidDate ||
        !isSecurityPaid ||
        !_isSecurityDepositEntered) {
      return false;
    }
    return !securityPaidDate.dateOnly.isAtSameMomentAs(
      booking.savedSecurityPaidDate(),
    );
  }

  /// Whether the request should carry the security paid date: the deposit is
  /// entered and paid, and it either just became paid or its date was edited.
  bool get _shouldSendSecurityPaidDate =>
      _canEditSecurityPaidDate &&
      isSecurityPaid &&
      _isSecurityDepositEntered &&
      (isSecurityPaid != (_originalIsSecurityPaid ?? true) ||
          _isSecurityPaidDateEdited);

  bool _hasRunningKmChanged() {
    final currentKm = runningKilometersController.text.trim();
    return currentKm != (_originalRunningKm ?? '');
  }

  /// Single parse point for the total-product-count field (empty → 0).
  int get _totalProductCountValue =>
      totalProductCountController.text.trim().toIntOrDefault();

  /// Only jewellery bookings carry a total product count — when no such
  /// product is selected the field is hidden and its value is ignored.
  bool get _hasTotalProductCountProducts => selectedProductsNotifier.value
      .hasServiceType((t) => t.hasTotalProductCount);

  bool _hasTotalProductCountChanged() {
    final booking = _originalBooking;
    if (booking == null || !_hasTotalProductCountProducts) return false;
    final original = booking.otherDetails.totalProductCount ?? 0;
    return _totalProductCountValue != original;
  }

  /// Locations are only editable (and only shown) for vehicle bookings.
  bool get _hasVehicleProducts =>
      selectedProductsNotifier.value.hasServiceType((t) => t.isVehicle);

  bool get _hasLocationStartChanged =>
      startLocationController.text.trim() !=
      (_originalBooking?.otherDetails.locationStart ?? '');

  bool get _hasLocationFromChanged =>
      pickupLocationController.text.trim() !=
      (_originalBooking?.otherDetails.locationFrom ?? '');

  bool get _hasLocationToChanged =>
      destinationLocationController.text.trim() !=
      (_originalBooking?.otherDetails.locationTo ?? '');

  bool _haveLocationsChanged() {
    if (_originalBooking == null || !_hasVehicleProducts) return false;
    return _hasLocationStartChanged ||
        _hasLocationFromChanged ||
        _hasLocationToChanged;
  }

  /// Builds the `details` update, mirroring the mobile edit flow:
  /// - if any location changed, all three locations are sent together;
  /// - if the total product count changed, it is sent.
  /// Locations and the count belong to different service types, so each
  /// group is sent independently. A cleared location is sent as `''` so it
  /// is cleared on the backend. Returns null when nothing changed.
  BookingOtherDetailsEntity? _buildChangedOtherDetails() {
    final countChanged = _hasTotalProductCountChanged();
    final locationsChanged = _haveLocationsChanged();
    if (!countChanged && !locationsChanged) return null;
    return BookingOtherDetailsEntity(
      totalProductCount: countChanged ? _totalProductCountValue : null,
      locationStart: locationsChanged
          ? startLocationController.text.trim()
          : null,
      locationFrom: locationsChanged
          ? pickupLocationController.text.trim()
          : null,
      locationTo: locationsChanged
          ? destinationLocationController.text.trim()
          : null,
    );
  }

  bool _hasDeliveryStatusChanged() {
    return deliveryStatus != _originalDeliveryStatus;
  }

  bool _hasPurchaseModeChanged() {
    return purchaseMode != _originalPurchaseMode;
  }

  bool _haveAdditionalChargesChanged() {
    if (_originalBooking == null) return true;
    if (_originalAdditionalCharges == null) return true;

    final currentCharges = additionalChargesNotifier.value;
    if (currentCharges.length != _originalAdditionalCharges!.length) {
      return true;
    }

    for (int i = 0; i < currentCharges.length; i++) {
      final current = currentCharges[i];
      final original = _originalAdditionalCharges![i];
      if (current.name != original.name || current.amount != original.amount) {
        return true;
      }
    }

    return false;
  }

  bool _haveProductsChanged() {
    final currentCount = selectedProductsNotifier.value.length;
    final originalCount = _originalBooking?.bookedItems.length ?? 0;
    if (currentCount != originalCount) return true;

    final currentIds = selectedProductsNotifier.value
        .map((p) => '${p.variant.variantId ?? p.variant.id}:${p.quantity}')
        .toSet();
    final originalIds = (_originalBooking?.bookedItems ?? [])
        .map((b) => '${b.variantId}:${b.quantity}')
        .toSet();
    if (currentIds != originalIds) return true;

    // Same lines: only the people's measurements may have been edited.
    final originalMeasurements = {
      for (final b in _originalBooking?.bookedItems ?? [])
        b.variantId ?? b.id: b.peopleMeasurements.fingerprint,
    };
    return selectedProductsNotifier.value.any((p) {
      final original =
          originalMeasurements[p.variant.variantId ?? p.variant.id];
      return original != null && original != p.peopleMeasurements.fingerprint;
    });
  }

  bool _haveDocumentsChanged() {
    final currentPaths = documentsNotifier.value.map((d) => d.path).toSet();
    final originalPaths = _originalDocuments?.map((d) => d.path).toSet() ?? {};
    return currentPaths != originalPaths;
  }

  bool _hasDescriptionChanged() {
    final current = descriptionController.text.trim();
    final original = _originalBooking?.description ?? '';
    return current != original;
  }
}
