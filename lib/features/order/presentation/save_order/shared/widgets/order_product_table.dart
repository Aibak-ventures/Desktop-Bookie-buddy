import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/common/widgets/zoomable_image_dialog.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_rental_days.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_on_enter.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// TODO(order-refactor): returned (read-only) rows with booking edit
// (phase 4).

/// The selected products table of an order form, bound to [cart].
///
/// With [days] (bookings) a Days column shows the rental days, with − / +
/// for the extra days where they can be changed, and each total is
/// multiplied by its line's days.
///
/// Keyboard: arrows move between a row's controls and between rows (up/down
/// change the quantity, or the days, while those are active), Enter on the
/// quantity moves to the price, and Enter on the price saves it and
/// finishes.
///
/// To add or change a column, edit [_Column] and its cell in
/// `_OrderProductTableState._cell`.
class OrderProductTable extends StatefulWidget {
  const OrderProductTable({
    required this.cart,
    this.days,
    this.quantityFocusRequest,
    this.onNavigatePastEnd,
    super.key,
  });

  final OrderProductCartController cart;

  /// The Days column; none when `null` (sales).
  final OrderRentalDays? days;

  /// Set to a line's [OrderProductRules.keyOf] to focus (and select) that
  /// line's quantity, e.g. right after it was added from search.
  final ValueListenable<int?>? quantityFocusRequest;

  /// Called when keyboard navigation moves past the last row (e.g. to focus
  /// the first field of the details panel).
  final VoidCallback? onNavigatePastEnd;

  @override
  State<OrderProductTable> createState() => _OrderProductTableState();
}

/// The table's columns, left to right. Each column has a minimum width; the
/// space above all minimums is shared by [flex], up to an optional [max].
enum _Column {
  slNo('Sl. No.', min: 40, max: 56, flex: 2),
  items('items', min: 200, flex: 18, alignStart: true),
  available('Available', min: 90, flex: 4),
  quantity('Quantity', min: 90, flex: 4),
  //TODO: move this days column from this product table to selected dates section or somewhere else like that apply to all products instead for individual
  days('Days', min: 90, flex: 4),
  price('Price / item', min: 90, flex: 4),
  total('Total', min: 90, flex: 4);

  const _Column(
    this.label, {
    required this.min,
    required this.flex,
    this.max = double.infinity,
    this.alignStart = false,
  });

  final String label;
  final double min;
  final double max;
  final int flex;
  final bool alignStart;

  /// The columns shown for [type]: stock only where it's checked, days only
  /// when the table has them.
  static List<_Column> visibleFor(OrderType type, {required bool hasDays}) => [
    for (final column in values)
      if (switch (column) {
        available => type.enforcesStock,
        days => hasDays,
        _ => true,
      })
        column,
  ];
}

/// The focusable controls of a row, left to right.
enum _RowElement {
  qtyMinus,
  qtyInput,
  qtyPlus,
  daysMinus,
  daysPlus,
  price;

  bool get isDayControl => this == daysMinus || this == daysPlus;
}

/// The editable fields and focus nodes of one table row.
class _RowState {
  _RowState(ProductSelectedEntity line)
    : quantity = TextEditingController(text: '${line.quantity}');

  final TextEditingController quantity;
  final price = TextEditingController();

  /// The price input's own node. It must not reuse the price text's node:
  /// that node keeps the text's Enter handler, which would reopen the edit.
  final priceInputFocus = FocusNode();
  final row = FocusNode();
  final elements = {
    for (final e in _RowElement.values)
      e: FocusNode(debugLabel: '${e.name} focus node'),
  };

  /// Whether the price shows as an input instead of text.
  bool isEditingPrice = false;

  /// The control last focused, so up/down keep the same column.
  _RowElement active = _RowElement.qtyInput;

  FocusNode get quantityFocus => elements[_RowElement.qtyInput]!;
  FocusNode get priceFocus => elements[_RowElement.price]!;

  void dispose() {
    quantity.dispose();
    price.dispose();
    priceInputFocus.dispose();
    row.dispose();
    for (final node in elements.values) {
      node.dispose();
    }
  }
}

class _OrderProductTableState extends State<OrderProductTable> {
  final _verticalScroll = ScrollController();
  final _horizontalScroll = ScrollController();

  /// Per-row state, by [OrderProductRules.keyOf].
  final _rowStates = <int, _RowState>{};

  OrderProductCartController get _cart => widget.cart;
  List<ProductSelectedEntity> get _products => _cart.products;
  OrderRentalDays? get _days => widget.days;

  /// The row controls that exist, left to right: the days' − / + only
  /// where the days can be changed.
  List<_RowElement> get _elements {
    final hasDayControls = _days?.canChangeExtraDays ?? false;
    return [
      for (final e in _RowElement.values)
        if (hasDayControls || !e.isDayControl) e,
    ];
  }

  @override
  void initState() {
    super.initState();
    widget.quantityFocusRequest?.addListener(_onQuantityFocusRequest);
  }

  @override
  void didUpdateWidget(OrderProductTable old) {
    super.didUpdateWidget(old);
    if (old.quantityFocusRequest != widget.quantityFocusRequest) {
      old.quantityFocusRequest?.removeListener(_onQuantityFocusRequest);
      widget.quantityFocusRequest?.addListener(_onQuantityFocusRequest);
    }
  }

  @override
  void dispose() {
    widget.quantityFocusRequest?.removeListener(_onQuantityFocusRequest);
    _verticalScroll.dispose();
    _horizontalScroll.dispose();
    for (final state in _rowStates.values) {
      state.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final layout = _TableLayout(
        constraints.maxWidth,
        _Column.visibleFor(_cart.type, hasDays: _days != null),
      );
      return Scrollbar(
        controller: _horizontalScroll,
        child: SingleChildScrollView(
          controller: _horizontalScroll,
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: layout.tableWidth,
            height: constraints.maxHeight,
            child: ListenableBuilder(
              listenable: Listenable.merge([_cart, ?_days]),
              builder: (context, _) => Column(
                children: [
                  _header(layout),
                  Expanded(child: _body(layout)),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  // ---- Layout ----

  Widget _header(_TableLayout layout) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: _TableLayout.sidePadding,
      vertical: 8,
    ),
    child: _line(layout, cell: _HeaderCell.new),
  );

  Widget _body(_TableLayout layout) {
    if (_products.isEmpty) return const _EmptyState();
    return ListView.builder(
      controller: _verticalScroll,
      padding: EdgeInsets.zero,
      itemCount: _products.length,
      itemBuilder: (_, index) => _row(layout, index),
    );
  }

  Widget _row(_TableLayout layout, int index) {
    final line = _products[index];
    final state = _stateOf(line);
    return Focus(
      focusNode: state.row,
      onKeyEvent: (_, event) => _onRowKey(index, event),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: _TableLayout.sidePadding,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
        ),
        child: _line(
          layout,
          cell: (column) => _cell(column, line, index),
          trailing: IconButton(
            icon: const Icon(Icons.close, size: 20, color: Colors.black87),
            onPressed: () => _remove(line),
          ),
        ),
      ),
    );
  }

  /// One table line: each visible column at its width, then [trailing].
  /// The header and every row use it, so their columns always line up.
  Widget _line(
    _TableLayout layout, {
    required Widget Function(_Column column) cell,
    Widget? trailing,
  }) => Row(
    spacing: _TableLayout.gap,
    children: [
      for (final column in layout.columns)
        SizedBox(width: layout.widthOf(column), child: cell(column)),
      SizedBox(width: _TableLayout.trailingWidth, child: trailing),
    ],
  );

  Widget _cell(_Column column, ProductSelectedEntity line, int index) =>
      switch (column) {
        _Column.slNo => Text(
          '${index + 1}',
          style: _Styles.serial,
          textAlign: TextAlign.center,
        ),
        _Column.items => _ItemCell(line: line),
        _Column.available => Center(child: _AvailabilityBadge(line: line)),
        _Column.quantity => _quantityCell(line),
        _Column.days => _daysCell(line),
        _Column.price => _priceCell(line),
        _Column.total => Center(
          child: Text(
            (line.amount * line.quantity * (_days?.daysFor(line) ?? 1))
                .toCurrency(),
            style: _Styles.total,
          ),
        ),
      };

  /// The rental days (the same on every row, as in the old screens), with
  /// − / + for the extra days where they can be changed.
  Widget _daysCell(ProductSelectedEntity line) {
    final days = _days!;
    final count = Text('${days.effectiveRentalDays}', style: _Styles.days);
    if (!days.canChangeExtraDays) return Center(child: count);
    final state = _stateOf(line);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        OrderOnEnter(
          focusNode: state.elements[_RowElement.daysMinus]!,
          onEnter: _removeDay,
          child: _StepButton(
            icon: Icons.remove,
            onTap: _removeDay,
            isDisabled: !days.canRemoveExtraDay,
          ),
        ),
        count,
        OrderOnEnter(
          focusNode: state.elements[_RowElement.daysPlus]!,
          onEnter: _addDay,
          child: _StepButton(icon: Icons.add, onTap: _addDay),
        ),
      ],
    );
  }

  Widget _quantityCell(ProductSelectedEntity line) {
    final state = _stateOf(line);
    final atStockLimit =
        _cart.type.enforcesStock &&
        line.quantity >= OrderProductRules.availableStockOf(line);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: 3,
      children: [
        OrderOnEnter(
          focusNode: state.elements[_RowElement.qtyMinus]!,
          onEnter: () => _decrement(line),
          child: _StepButton(icon: Icons.remove, onTap: () => _decrement(line)),
        ),
        SizedBox(
          width: 25,
          height: 20,
          child: TextField(
            controller: state.quantity,
            focusNode: state.quantityFocus,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            style: _Styles.quantity,
            decoration: _Styles.inlineField(horizontalPadding: 4),
            onSubmitted: (value) =>
                _saveTypedQuantity(line, value, moveToPrice: true),
            onTapOutside: (_) => _saveTypedQuantity(line, state.quantity.text),
          ),
        ),
        OrderOnEnter(
          focusNode: state.elements[_RowElement.qtyPlus]!,
          onEnter: () => _increment(line),
          child: _StepButton(
            icon: Icons.add,
            onTap: () => _increment(line),
            isDisabled: atStockLimit,
          ),
        ),
      ],
    );
  }

  Widget _priceCell(ProductSelectedEntity line) {
    final state = _stateOf(line);
    if (state.isEditingPrice) {
      return Center(
        child: SizedBox(
          width: 80,
          height: 32,
          child: TextField(
            controller: state.price,
            focusNode: state.priceInputFocus,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.right,
            style: _Styles.priceInput,
            decoration: _Styles.inlineField(horizontalPadding: 8),
            onSubmitted: (_) => _saveEditingPrice(line),
            onTapOutside: (_) => _saveEditingPrice(line),
          ),
        ),
      );
    }
    return OrderOnEnter(
      focusNode: state.priceFocus,
      onEnter: () => _startEditingPrice(line),
      child: GestureDetector(
        onTap: () => _startEditingPrice(line),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Text('${line.amount}', style: _Styles.price),
            const Icon(Icons.edit_outlined, size: 16, color: AppColors.purple),
          ],
        ),
      ),
    );
  }

  // ---- Row state ----

  /// The row's state, created on first use. Keeps the quantity field in step
  /// with the cart (e.g. after +/−) unless the user is typing in it.
  _RowState _stateOf(ProductSelectedEntity line) {
    final state = _rowStates.putIfAbsent(
      OrderProductRules.keyOf(line),
      () => _RowState(line),
    );
    final quantity = '${line.quantity}';
    if (!state.quantityFocus.hasFocus && state.quantity.text != quantity) {
      state.quantity.text = quantity;
    }
    return state;
  }

  /// The row of the line with [key] in the cart, or -1. Found by key: the
  /// cart replaces line objects on every change.
  int _indexOfKey(int key) =>
      _products.indexWhere((p) => OrderProductRules.keyOf(p) == key);

  void _forgetRow(ProductSelectedEntity line) =>
      _rowStates.remove(OrderProductRules.keyOf(line))?.dispose();

  // ---- Cart actions ----

  void _showError(String? error) {
    if (error != null) context.showSnackBar(error, isError: true);
  }

  void _addDay() => _days?.addExtraDay();

  void _removeDay() {
    if (_days?.canRemoveExtraDay ?? false) _days!.removeExtraDay();
  }

  void _increment(ProductSelectedEntity line) =>
      _showError(_cart.increment(line));

  void _decrement(ProductSelectedEntity line) {
    final removesLine = line.quantity <= 1;
    _cart.decrement(line);
    if (removesLine) _forgetRow(line);
  }

  void _remove(ProductSelectedEntity line) {
    _cart.remove(line);
    _forgetRow(line);
  }

  void _saveTypedQuantity(
    ProductSelectedEntity line,
    String value, {
    bool moveToPrice = false,
  }) {
    final state = _stateOf(line);
    final error = _cart.setQuantity(line, int.tryParse(value.trim()) ?? 0);
    if (error != null) {
      state.quantity.text = '${line.quantity}';
      _showError(error);
      return;
    }
    state.quantityFocus.unfocus();
    if (moveToPrice) {
      state.active = _RowElement.price;
      _startEditingPrice(line);
    }
  }

  /// Shows the price input of [line] (closing any other one) and focuses it.
  void _startEditingPrice(ProductSelectedEntity line) {
    final state = _stateOf(line);
    setState(() {
      for (final other in _rowStates.values) {
        other.isEditingPrice = false;
      }
      state
        ..isEditingPrice = true
        ..price.text = '${line.amount}';
    });
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => state.priceInputFocus.requestFocus(),
    );
  }

  /// Saves the typed price and shows the price text again.
  void _saveEditingPrice(ProductSelectedEntity line) {
    final state = _stateOf(line);
    if (!state.isEditingPrice) return;
    final price = int.tryParse(state.price.text);
    final error = price == null
        ? 'Please enter a valid product price'
        : _cart.setPrice(line, price);
    if (error != null) {
      _showError(error);
      return;
    }
    setState(() => state.isEditingPrice = false);
    state.priceInputFocus.unfocus();
  }

  // ---- Keyboard ----

  /// Focuses the requested line's quantity. Waits a frame: a just-added line
  /// isn't in the list yet.
  void _onQuantityFocusRequest() {
    final key = widget.quantityFocusRequest?.value;
    if (key == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final index = _indexOfKey(key);
      if (mounted && index >= 0) _focusRow(index, _RowElement.qtyInput);
    });
  }

  /// Focuses [element] of the row at [index]; past the last row it calls
  /// [OrderProductTable.onNavigatePastEnd]. Indexes below 0 are ignored.
  void _focusRow(int index, _RowElement element, {bool isRetry = false}) {
    if (index < 0) return;
    if (index >= _products.length) {
      widget.onNavigatePastEnd?.call();
      return;
    }
    final line = _products[index];
    final state = _stateOf(line)..active = element;

    // The list only builds rows near the visible area, so a far row (e.g. a
    // new line at the end of a long list) has no field to focus yet: scroll
    // the list near it first, then focus once it's built.
    if (state.row.context == null && !isRetry) {
      _jumpNear(index);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusRow(index, element, isRetry: true);
      });
      return;
    }

    switch (element) {
      case _RowElement.price:
        _startEditingPrice(line);
      case _RowElement.qtyInput:
        // Selected, so typing replaces the quantity.
        state.quantity.selection = TextSelection(
          baseOffset: 0,
          extentOffset: state.quantity.text.length,
        );
        state.quantityFocus.requestFocus();
      case _RowElement.qtyMinus ||
          _RowElement.qtyPlus ||
          _RowElement.daysMinus ||
          _RowElement.daysPlus:
        state.elements[element]!.requestFocus();
    }
    _scrollTo(state);
  }

  /// Jumps the products list to roughly where the row at [index] is; the
  /// exact position follows in [_scrollTo] once the row is built.
  void _jumpNear(int index) {
    if (!_verticalScroll.hasClients) return;
    final position = _verticalScroll.position;
    final fraction = _products.length < 2
        ? 1.0
        : index / (_products.length - 1);
    _verticalScroll.jumpTo(
      position.minScrollExtent +
          fraction * (position.maxScrollExtent - position.minScrollExtent),
    );
  }

  /// Scrolls the products list (only it, not the page or the sideways
  /// scroll) just enough to show the row; does nothing if it's visible.
  void _scrollTo(_RowState state) =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final row = state.row.context?.findRenderObject();
        if (!mounted || row == null || !_verticalScroll.hasClients) return;
        final viewport = RenderAbstractViewport.of(row);
        final position = _verticalScroll.position;
        final top = viewport.getOffsetToReveal(row, 0).offset;
        final bottom = viewport.getOffsetToReveal(row, 1).offset;
        final target = position.pixels > top
            ? top
            : position.pixels < bottom
            ? bottom
            : null;
        if (target == null) return;
        _verticalScroll.animateTo(
          target.clamp(position.minScrollExtent, position.maxScrollExtent),
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
        );
      });

  /// Left/right move between a row's controls, wrapping to the previous or
  /// next row; up/down move between rows in the same column, or change the
  /// quantity (or the days) while its control is active.
  KeyEventResult _onRowKey(int index, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final line = _products[index];
    final state = _stateOf(line);
    final elements = _elements;
    // The focused control, however focus got there (arrows, Tab); else the
    // last one the arrows moved to (e.g. while the price input is open).
    final active =
        elements.where((e) => state.elements[e]!.hasFocus).firstOrNull ??
        (elements.contains(state.active) ? state.active : elements.first);
    final onQuantity = active == _RowElement.qtyInput;

    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowRight:
        active == elements.last
            ? _focusRow(index + 1, elements.first)
            : _focusRow(index, elements[elements.indexOf(active) + 1]);
      case LogicalKeyboardKey.arrowLeft:
        if (active != elements.first) {
          _focusRow(index, elements[elements.indexOf(active) - 1]);
        } else if (index > 0) {
          _focusRow(index - 1, elements.last);
        }
      case LogicalKeyboardKey.arrowDown:
        if (onQuantity) {
          _decrement(line);
        } else if (active.isDayControl) {
          _removeDay();
        } else {
          _focusRow(index + 1, active);
        }
      case LogicalKeyboardKey.arrowUp:
        if (onQuantity) {
          _increment(line);
        } else if (active.isDayControl) {
          _addDay();
        } else {
          _focusRow(index - 1, active);
        }
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }
}

/// Column widths for the available width.
///
/// The table is never narrower than all minimums plus padding (it scrolls
/// sideways instead). Above that, space is shared by flex: a column whose
/// share falls outside its min/max gets clamped, and the rest is shared
/// again among the others.
class _TableLayout {
  _TableLayout(double availableWidth, this.columns) {
    final fixed = 2 * sidePadding + trailingWidth + gap * columns.length;
    final minWidth = fixed + columns.fold(0.0, (sum, c) => sum + c.min);
    tableWidth = availableWidth < minWidth ? minWidth : availableWidth;
    _share(tableWidth - fixed);
  }

  static const sidePadding = 16.0;
  static const gap = 4.0;

  /// The space after the last column (the rows' remove button).
  static const trailingWidth = 50.0;

  final List<_Column> columns;
  late final double tableWidth;
  final _widths = <_Column, double>{};

  double widthOf(_Column column) => _widths[column]!;

  void _share(double space) {
    final open = [...columns];
    var remaining = space;
    while (open.isNotEmpty) {
      final flex = open.fold(0, (sum, c) => sum + c.flex);
      double shareOf(_Column c) => remaining * c.flex / flex;
      final clamped = [
        for (final c in open)
          if (shareOf(c) < c.min || shareOf(c) > c.max) c,
      ];
      if (clamped.isEmpty) {
        for (final c in open) {
          _widths[c] = shareOf(c);
        }
        return;
      }
      for (final c in clamped) {
        _widths[c] = shareOf(c).clamp(c.min, c.max);
        remaining -= _widths[c]!;
        open.remove(c);
      }
    }
  }
}

/// Text styles and decorations used in more than one place.
abstract final class _Styles {
  static const header = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.charcoal,
  );
  static const name = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.charcoal,
  );
  static const price = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.charcoal,
  );
  static const days = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );
  static const total = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.charcoal,
  );
  static const quantity = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );
  static const priceInput = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );
  static final serial = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: Colors.grey.shade700,
  );
  static final details = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: Colors.grey.shade600,
  );

  /// The small outlined quantity / price inputs.
  static InputDecoration inlineField({required double horizontalPadding}) =>
      InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.purple),
        ),
      );
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell(this.column);

  final _Column column;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 4),
    decoration: BoxDecoration(
      color: const Color(0xFFF9F9F9),
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: Colors.grey.shade200),
    ),
    alignment: column.alignStart ? Alignment.centerLeft : Alignment.center,
    child: Padding(
      padding: column.alignStart
          ? const EdgeInsets.only(left: 12)
          : const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        column.label,
        style: _Styles.header,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 48,
            color: Colors.grey.shade200,
          ),
          const SizedBox(height: 16),
          Text(
            'No items selected',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Select a service and click on products to add them',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
          ),
        ],
      ),
    ),
  );
}

/// The product image (click to zoom), its name, and below it the variant
/// and specifications.
class _ItemCell extends StatelessWidget {
  const _ItemCell({required this.line});

  final ProductSelectedEntity line;

  @override
  Widget build(BuildContext context) {
    final details = _details;
    return Row(
      spacing: 16,
      children: [
        _Thumbnail(line: line),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                line.variant.name,
                style: _Styles.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (details.isNotEmpty)
                Text(
                  details,
                  style: _Styles.details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// "Variant • Category • Model • Colour", skipping empty parts.
  String get _details {
    final variant = line.variant;
    final hasVariant = variant.mainServiceType.isMultiVariantProductType;
    return <String>{
      for (final part in [
        if (hasVariant) variant.variantAttribute,
        variant.category,
        variant.model,
        variant.color,
      ])
        if (part != null && part.isNotEmpty) part,
    }.join(' • ');
  }
}

/// The product thumbnail; a click opens the original image.
class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.line});

  final ProductSelectedEntity line;

  @override
  Widget build(BuildContext context) {
    final variant = line.variant;
    final imageUrl = variant.thumbnailImage ?? variant.productImage;
    final hasImage = imageUrl != null && imageUrl.isNotEmpty;
    return MouseRegion(
      cursor: hasImage ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: hasImage
            ? () => ZoomableImageDialog.show(
                context,
                imageUrl: variant.productImage ?? imageUrl,
                title: variant.name,
              )
            : null,
        child: Container(
          width: 48,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: Colors.grey.shade100,
            border: Border.all(color: Colors.grey.shade200),
            image: hasImage
                ? DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: hasImage
              ? Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.zoom_in,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                )
              : const Icon(
                  Icons.image_not_supported,
                  size: 20,
                  color: Colors.grey,
                ),
        ),
      ),
    );
  }
}

/// "N left" in green, or "No stock" in red.
class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge({required this.line});

  final ProductSelectedEntity line;

  @override
  Widget build(BuildContext context) {
    final available = line.variant.remainingStock ?? line.variant.stock;
    final isOutOfStock = available != null && available <= 0;
    final color = isOutOfStock
        ? const Color(0xFFE53935)
        : const Color(0xFF27AE60);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
        decoration: BoxDecoration(
          color: isOutOfStock
              ? const Color(0x1CFF3B30)
              : const Color(0x1C1FD300),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            Text(
              isOutOfStock
                  ? 'No stock'
                  : (available != null ? '$available left' : '-'),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The small purple − / + button.
class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.onTap,
    this.isDisabled = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: isDisabled ? null : onTap,
    borderRadius: BorderRadius.circular(4),
    child: Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: isDisabled ? Colors.grey.shade300 : const Color(0xFFF3F0FF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(
        icon,
        size: 12,
        color: isDisabled ? Colors.grey.shade500 : AppColors.purple,
      ),
    ),
  );
}
