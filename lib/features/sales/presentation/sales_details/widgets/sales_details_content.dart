import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/details_drawer_body.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/bloc/sales_details_bloc/sales_details_bloc.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_action_bar.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_customer_section.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_dates_section.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_header_section.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_items_section.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_notes_section.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_payment_section.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/widgets/sales_details_staff_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The actual sale-details view: every section (header, dates, items,
/// customer, notes, staff, payment) plus the bottom action bar, driven by
/// [SalesDetailsBloc]. Content-wise this is screen-equivalent — it just
/// happens to always be shown inside [SalesDetailsDrawer]'s slide-in chrome
/// rather than a full-screen route.
class SalesDetailsContent extends StatelessWidget {
  final int selectedSaleId;

  const SalesDetailsContent({super.key, required this.selectedSaleId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalesDetailsBloc, SalesDetailsState>(
      builder: (context, state) {
        final isSelected = state.saleId == selectedSaleId;
        final sale = isSelected ? state.sale : null;
        return DetailsDrawerBody(
          loadError: isSelected ? state.loadError : null,
          onRetry: () => context.read<SalesDetailsBloc>().add(
            SalesDetailsEvent.fetchSaleDetails(selectedSaleId),
          ),
          isBusy: state.isDeleting,
          details: sale == null ? null : _details(sale),
        );
      },
    );
  }

  Widget _details(SaleDetailsEntity sale) => Column(
    key: ValueKey('sale_${sale.id}'),
    children: [
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SalesDetailsHeaderSection(sale: sale),
              const SizedBox(height: 16),
              SalesDetailsDatesSection(sale: sale),
              const SizedBox(height: 24),
              SalesDetailsItemsSection(sale: sale),
              const SizedBox(height: 24),
              if (sale.client != null || sale.clientPhone.isNotEmpty) ...[
                SalesDetailsCustomerSection(sale: sale),
                const SizedBox(height: 24),
              ],
              if (sale.description.isNotEmpty) ...[
                SalesDetailsNotesSection(sale: sale),
                const SizedBox(height: 24),
              ],
              if (sale.staffName != null && sale.staffName!.isNotEmpty) ...[
                SalesDetailsStaffSection(sale: sale),
                const SizedBox(height: 24),
              ],
              SalesDetailsPaymentSection(sale: sale),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      SalesDetailsActionBar(sale: sale),
    ],
  );
}
