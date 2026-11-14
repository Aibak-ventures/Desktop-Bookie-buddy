import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_web/features/staff/domain/entities/staff_entity/staff_entity.dart';
import 'package:bookie_buddy_web/features/staff/domain/usecases/get_staffs_usecase.dart';
import 'package:bookie_buddy_web/features/staff/presentation/bloc/staff_search_cubit/staff_search_cubit.dart';
import 'package:bookie_buddy_web/features/staff/presentation/widgets/staff_search_name_field.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _staffs = [
  StaffEntity(id: 1, name: 'Ravi', phoneNumber: '+911111111111'),
  StaffEntity(id: 2, name: 'Sana', phoneNumber: '+912222222222'),
];

class _FakeGetStaffs implements GetStaffsUseCase {
  @override
  Future<PaginationModel<StaffEntity>> call({int page = 1}) async =>
      PaginationModel(data: _staffs);
}

void main() {
  testWidgets('arrows pick a staff member without scrolling the screen', (
    tester,
  ) async {
    final cubit = StaffSearchCubit(getStaffs: _FakeGetStaffs())..getAllStaffs();
    addTearDown(cubit.close);
    final name = TextEditingController();
    addTearDown(name.dispose);
    final focus = FocusNode();
    addTearDown(focus.dispose);
    final horizontal = ScrollController();
    addTearDown(horizontal.dispose);
    final vertical = ScrollController();
    addTearDown(vertical.dispose);

    // As on the order screen: the field inside a vertical and a sideways
    // scroll view, neither at its start.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: SingleChildScrollView(
              controller: horizontal,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 1600,
                height: 600,
                child: SingleChildScrollView(
                  controller: vertical,
                  child: Column(
                    children: [
                      const SizedBox(height: 300),
                      Center(
                        child: SizedBox(
                          width: 300,
                          child: StaffSearchNameField(
                            nameController: name,
                            focusNode: focus,
                          ),
                        ),
                      ),
                      const SizedBox(height: 900),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    horizontal.jumpTo(200);
    vertical.jumpTo(100);
    await tester.pump();

    focus.requestFocus();
    await tester.pumpAndSettle();
    expect(find.text('Ravi'), findsOneWidget, reason: 'list opens on focus');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    // The old loop never settled: pumpAndSettle would time out here.
    await tester.pumpAndSettle();
    expect(horizontal.offset, 200);
    expect(vertical.offset, 100);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(cubit.state.selectedStaff?.name, 'Sana');
    expect(name.text, 'Sana');
  });
}
