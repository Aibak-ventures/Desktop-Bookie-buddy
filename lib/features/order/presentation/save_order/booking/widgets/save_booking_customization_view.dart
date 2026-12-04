import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/dialogs/show_discard_dialog.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_customization_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_customization_editors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:material_ui/material_ui.dart';

/// "Add Customization" (copied from the old booking screen), shown in place
/// of the products while open: the lines to customize on the left, the open
/// line's editor on the right ([SaveBookingCustomizationEditor]).
///
/// Dresses and costumes get people's measurements, vehicles their running
/// kilometers; Save writes the open line to [cart], Save & Next also moves
/// to the next line (or back, after the last). Leaving or switching lines
/// with unsaved edits asks first.
class SaveBookingCustomizationView extends StatefulWidget {
  const SaveBookingCustomizationView({
    required this.cart,
    required this.onBack,
    super.key,
  });

  final OrderProductCartController cart;
  final VoidCallback onBack;

  @override
  State<SaveBookingCustomizationView> createState() =>
      _SaveBookingCustomizationViewState();
}

class _SaveBookingCustomizationViewState
    extends State<SaveBookingCustomizationView> {
  late final _customization = SaveBookingCustomizationController(
    cart: widget.cart,
  );
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _customization.dispose();
    super.dispose();
  }

  bool get _isValid => _formKey.currentState?.validate() ?? true;

  /// `true` when there's nothing unsaved, or the user agreed to drop it.
  Future<bool> _confirmDiscard({bool formOnly = false}) async {
    final dirty = formOnly
        ? _customization.isFormDirty
        : _customization.isDirty;
    if (!dirty) return true;
    final discard = await showDiscardDialog(
      context,
      message:
          'Are you sure you want to discard your changes? The measurements '
          'you entered will be lost.',
    );
    return discard ?? false;
  }

  Future<void> _back() async {
    if (await _confirmDiscard() && mounted) widget.onBack();
  }

  Future<void> _select(ProductSelectedEntity line) async {
    if (await _confirmDiscard() && mounted) _customization.select(line);
  }

  void _save({bool next = false}) {
    if (!_isValid) return;
    _customization.save();
    if (next && !_customization.selectNext()) widget.onBack();
  }

  /// Finishes: saves what's open (no discard prompt), then back to the
  /// products. Invalid input keeps the screen open with its errors.
  void _done() {
    if (_customization.isDirty) {
      if (!_isValid) return;
      _customization.save();
    }
    widget.onBack();
  }

  void _donePerson() {
    if (_isValid) _customization.donePerson();
  }

  Future<void> _backToList() async {
    if (await _confirmDiscard(formOnly: true) && mounted) {
      _customization.backToList();
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _customization,
    builder: (context, _) => Container(
      color: Colors.white,
      child: Column(
        children: [
          _Header(
            line: _customization.selected,
            onBack: _back,
            onSave: _save,
            onSaveAndNext: () => _save(next: true),
            onDone: _done,
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 350,
                  child: _LineList(
                    lines: _customization.lines,
                    selected: _customization.selected,
                    onSelect: _select,
                  ),
                ),
                Container(width: 1, color: Colors.grey.shade200),
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: SaveBookingCustomizationEditor(
                      customization: _customization,
                      onDonePerson: _donePerson,
                      onBackToList: _backToList,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Back, the title (with the open line), Save and Save & Next.
class _Header extends StatelessWidget {
  const _Header({
    required this.line,
    required this.onBack,
    required this.onSave,
    required this.onSaveAndNext,
    required this.onDone,
  });

  final ProductSelectedEntity? line;
  final VoidCallback onBack;
  final VoidCallback onSave;
  final VoidCallback onSaveAndNext;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final line = this.line;
    final hasLine = line != null;
    final isVehicle = line?.variant.mainServiceType.isVehicle ?? false;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        spacing: 8,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.purpleSoft),
            onPressed: onBack,
            tooltip: 'Back to products',
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // As on mobile: a vehicle has "More Details".
                  isVehicle ? 'More Details' : 'Add Customization',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.charcoal,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  hasLine
                      ? isVehicle
                            ? 'Adding details for ${line.variant.name}'
                            : 'Adding measurements for ${line.variant.name}'
                      : 'Select a product to customize',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF636E72),
                  ),
                ),
              ],
            ),
          ),
          // Save
          OutlinedButton.icon(
            onPressed: hasLine ? onSave : null,
            icon: const Icon(Icons.save_outlined, size: 16),
            label: const Text('Save', style: TextStyle(fontSize: 13)),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.purple,
              side: const BorderSide(color: AppColors.purple),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),
          // Save & Next
          ElevatedButton.icon(
            onPressed: hasLine ? onSaveAndNext : null,
            icon: const Icon(Icons.skip_next, size: 16),
            label: const Text('Save & Next', style: TextStyle(fontSize: 13)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              elevation: 0,
            ),
          ),
          // Done
          ElevatedButton.icon(
            onPressed: onDone,
            icon: const Icon(Icons.done_all_rounded, size: 16),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF27AE60),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              elevation: 0,
            ),
            label: const Text('Done', style: TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

/// "Items / Status": the lines to customize; the open one is highlighted.
class _LineList extends StatelessWidget {
  const _LineList({
    required this.lines,
    required this.selected,
    required this.onSelect,
  });

  final List<ProductSelectedEntity> lines;
  final ProductSelectedEntity? selected;
  final ValueChanged<ProductSelectedEntity> onSelect;

  @override
  Widget build(BuildContext context) => Container(
    color: AppColors.offWhite,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              const Text(
                'Items',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.charcoal,
                ),
              ),
              const Spacer(),
              Text(
                'Status',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              for (final line in lines)
                _LineTile(
                  line: line,
                  isSelected:
                      selected != null &&
                      OrderProductRules.keyOf(selected!) ==
                          OrderProductRules.keyOf(line),
                  onTap: () => onSelect(line),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// The line's image, name and details, what it has so far, and
/// Active / Edit / Add.
class _LineTile extends StatelessWidget {
  const _LineTile({
    required this.line,
    required this.isSelected,
    required this.onTap,
  });

  final ProductSelectedEntity line;
  final bool isSelected;
  final VoidCallback onTap;

  /// "1200 Km" for a vehicle; the people or measurement count otherwise.
  String? get _status {
    if (!SaveBookingCustomizationController.isCustomized(line)) return null;
    if (line.variant.mainServiceType.isVehicle) {
      return '${line.runningKilometers} Km';
    }
    final people = line.peopleMeasurements;
    return people.haveMultiple
        ? '${people.length} people'
        : '${people.allValues.length}';
  }

  @override
  Widget build(BuildContext context) {
    final variant = line.variant;
    final image = variant.thumbnailImage ?? variant.productImage;
    final status = _status;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isSelected ? null : onTap,
      child: MouseRegion(
        cursor: isSelected ? MouseCursor.defer : SystemMouseCursors.click,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFE8E4FF) : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppColors.purpleSoft : Colors.grey.shade200,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            spacing: 12,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: image != null && image.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.network(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              Icon(Icons.image, color: Colors.grey.shade400),
                        ),
                      )
                    : Icon(Icons.image, color: Colors.grey.shade400),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      variant.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.charcoal,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        for (final (text, icon) in [
                          (variant.variantAttribute, Icons.label),
                          (variant.color, Icons.palette),
                          (variant.model, Icons.style),
                          (variant.category, Icons.category),
                        ])
                          if (text != null && text.isNotEmpty)
                            _Chip(label: text, icon: icon),
                      ],
                    ),
                  ],
                ),
              ),
              // Long statuses ("1200 Km") shrink before the name gives way.
              if (status != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF27AE60),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        size: 14,
                        color: Colors.white,
                      ),
                      Flexible(
                        child: Text(
                          status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small grey detail chip (size, colour, model, category).
class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
    decoration: BoxDecoration(
      color: const Color(0xFFF0F0F0),
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: Colors.grey.shade300, width: 0.5),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Icon(icon, size: 10, color: Colors.grey.shade600),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
