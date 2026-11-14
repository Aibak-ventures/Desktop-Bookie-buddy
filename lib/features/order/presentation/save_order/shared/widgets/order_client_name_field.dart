import 'package:bookie_buddy_web/features/client/presentation/bloc/client_cubit/client_cubit.dart';
import 'package:bookie_buddy_web/features/client/presentation/widgets/client_search_name_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The client name field of an order form, with search: picking a client
/// fills [client] (name and phones) and links the order to it; clearing
/// empties the client fields. Reads a screen-scoped [ClientCubit] from the
/// context (as `OrderStaffField` does with staff).
class OrderClientNameField extends StatelessWidget {
  const OrderClientNameField({
    required this.client,
    required this.hintText,
    this.errorText,
    this.focusNode,
    this.onSubmitName,
    this.onClientSelected,
    super.key,
  });

  final OrderClientSectionController client;
  final String hintText;
  final String? errorText;
  final FocusNode? focusNode;

  /// Enter on a typed name, without picking a client.
  final VoidCallback? onSubmitName;

  /// A client was picked from the list.
  final VoidCallback? onClientSelected;

  @override
  Widget build(BuildContext context) => BlocListener<ClientCubit, ClientState>(
    // Fires for the picked client, then again once its full details
    // (E.164 phones) are fetched.
    listenWhen: (a, b) => a.selectedClient != b.selectedClient,
    listener: (_, state) {
      final picked = state.selectedClient;
      if (picked != null) client.selectClient(picked);
    },
    child: ClientSearchNameField(
      nameController: client.name,
      hitText: hintText,
      errorText: errorText,
      onClear: client.clear,
      focusNode: focusNode,
      onSubmitName: onSubmitName,
      onClientSelected: onClientSelected == null
          ? null
          : (_) => onClientSelected!(),
    ),
  );
}
