import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_rental_unit_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_payment_history_entity/booking_payment_history_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_security_payment_entity/booking_security_payment_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/user_entity/user_entity.dart';
import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/core/session/secure_action_auth_session_manager.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/bloc/accounts_cubit/accounts_cubit.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:bookie_buddy_web/features/booking/data/models/document_file_model.dart';
import 'package:bookie_buddy_web/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/add_refund_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/cancel_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_payment_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_refund_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_security_refunded_payment_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/get_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_booking_status_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_delivery_status_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_partial_return_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_payment_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_security_paid_status_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_security_refund_usecase.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_bloc/booking_details_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/controllers/security_collection_controller.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/components/booking_security_amount_row.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/sections/booking_details_header_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

typedef _SecurityCall = ({bool isPaid, int? accountId, DateTime? paidDate});

class _Repository extends Fake implements IBookingRepository {
  final security = <_SecurityCall>[];
  final deliveries = <DeliveryStatus>[];
  Object? securityError;
  Object? deliveryError;
  int loads = 0;

  @override
  Future<BookingDetailsEntity> getBooking(int bookingId) async {
    loads++;
    return _booking();
  }

  @override
  Future<void> updateSecurityPaidStatus({
    required int bookingId,
    required bool isPaid,
    int? accountId,
    DateTime? paidDate,
  }) async {
    security.add((isPaid: isPaid, accountId: accountId, paidDate: paidDate));
    if (securityError case final error?) throw error;
  }

  @override
  Future<void> updateDeliveryStatus(
    int bookingId,
    DeliveryStatus status,
  ) async {
    deliveries.add(status);
    if (deliveryError case final error?) throw error;
  }
}

class _Datasource extends Fake implements BookingRemoteDatasource {
  Map<String, dynamic>? sent;
  var status = CustomResponseStatus.success;

  @override
  Future<CustomResponseModel> updateBookingPartial(
    int bookingId,
    Map<String, dynamic> partialData, {
    List<DocumentFileModel>? newDocuments,
    List<String>? removedDocumentUrls,
  }) async {
    sent = partialData;
    return CustomResponseModel(
      status: status,
      message: 'server message',
      devMessage: '',
      meta: null,
      data: null,
    );
  }
}

const _cash = AccountEntity(
  id: 3,
  accountName: 'Cash',
  accountType: AccountType.cash,
  isActive: true,
  isDefault: true,
  createdAt: '2026-01-01',
);

const _bank = AccountEntity(
  id: 4,
  accountName: 'Bank',
  accountType: AccountType.bank,
  isActive: true,
  isDefault: false,
  createdAt: '2026-01-01',
);

class _Auth extends Fake implements IAuthRepository {
  @override
  Future<void> secretLogin(String password) async {
    if (password != 'right') throw 'Wrong password';
  }
}

class _Accounts extends Cubit<AccountsState> implements AccountsCubit {
  _Accounts(super.initialState);

  @override
  Future<void> loadAccounts({bool forceRefresh = false}) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _User extends Cubit<UserEntity?> implements UserCubit {
  _User() : super(null);

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

BookingDetailsEntity _booking({
  bool isPaid = false,
  BookingStatus bookingStatus = BookingStatus.upcoming,
  DeliveryStatus deliveryStatus = DeliveryStatus.booked,
  bool hasRefund = false,
}) => BookingDetailsEntity(
  id: 7,
  invoiceId: 'INV-7',
  createdAt: '2026-01-01T10:00:00',
  bookedDate: '2026-01-01T10:00:00',
  pickupDate: null,
  returnDate: '2026-01-05T10:00:00',
  totalAmount: 1000,
  totalAmountWithSecurity: 3000,
  paidAmount: 0,
  paidAmountWithSecurity: 0,
  totalPayable: 3000,
  purchaseMode: PurchaseMode.normal,
  bookingStatus: bookingStatus,
  paymentStatus: PaymentStatus.pending,
  deliveryStatus: deliveryStatus,
  otherDetails: const BookingOtherDetailsEntity(),
  client: const ClientEntity(name: 'Client', phone1: '+910000000000'),
  bookedItems: const [],
  securityTransactionHistory: [
    if (hasRefund)
      const BookingSecurityRefundHistoryEntity(
        id: 1,
        amount: 10,
        accountName: null,
        accountId: null,
        note: '',
        type: SecurityPaymentHistoryType.refund,
        createdAt: '2026-01-03T10:00:00',
      ),
  ],
  securityTransactionSummary: const BookingSecuritySummaryEntity(
    totalSecurityAmount: 2000,
    totalRefunded: 0,
    totalDeducted: 0,
    pendingDeposit: 2000,
  ),
  securityPayment: const BookingSecurityPaymentEntity(amount: 2000),
  pickupTime: null,
  returnTime: null,
  refundTotal: 0,
  refundableBalance: 0,
  rentalUnit: BookingRentalUnit.daily,
  isSecurityPaid: isPaid,
  balanceAmount: 3000,
);

void main() {
  late _Repository repo;
  late BookingDetailsBloc bloc;

  setUp(() {
    repo = _Repository();
    bloc = BookingDetailsBloc(
      getBooking: GetBookingUseCase(repo),
      updateDeliveryStatus: UpdateDeliveryStatusUseCase(repo),
      updateBookingStatus: UpdateBookingStatusUseCase(repo),
      updatePayment: UpdatePaymentUseCase(repo),
      deletePayment: DeletePaymentUseCase(repo),
      cancelBooking: CancelBookingUseCase(repo),
      deleteBooking: DeleteBookingUseCase(repo),
      addRefund: AddRefundUseCase(repo),
      deleteRefund: DeleteRefundUseCase(repo),
      updateSecurityPaidStatus: UpdateSecurityPaidStatusUseCase(repo),
      updateSecurityRefund: UpdateSecurityRefundUseCase(repo),
      deleteSecurityRefundedPayment: DeleteSecurityRefundedPaymentUseCase(repo),
      updatePartialReturn: UpdatePartialReturnUseCase(repo),
      bookingChanges: BookingChanges(),
    );
  });
  tearDown(() => bloc.close());

  group('repository', () {
    late _Datasource datasource;
    late BookingRepositoryImpl repository;

    setUp(() {
      datasource = _Datasource();
      repository = BookingRepositoryImpl(datasource);
    });

    test('paid sends only the security fields', () async {
      await repository.updateSecurityPaidStatus(
        bookingId: 7,
        isPaid: true,
        accountId: 3,
        paidDate: DateTime(2026, 1, 2),
      );
      expect(datasource.sent, {
        'security_amount_is_paid': true,
        'security_account_id': 3,
        'security_paid_at': '02-01-2026',
      });
    });

    test('unpaid sends no account or date', () async {
      await repository.updateSecurityPaidStatus(bookingId: 7, isPaid: false);
      expect(datasource.sent, {'security_amount_is_paid': false});
    });

    test('throws the server message when not successful', () async {
      datasource.status = CustomResponseStatus.insufficientStock;
      await expectLater(
        repository.updateSecurityPaidStatus(bookingId: 7, isPaid: false),
        throwsA('server message'),
      );
    });
  });

  group('bloc', () {
    Future<String?> save({
      DeliveryStatus? deliveryStatus,
      DateTime? paidDate,
    }) => bloc.addAndWait(
      BookingDetailsEvent.updateSecurityPaidStatus(
        bookingId: 7,
        isPaid: true,
        accountId: 3,
        paidDate: paidDate,
        deliveryStatus: deliveryStatus,
      ),
      7,
    );

    test('saves the deposit alone', () async {
      expect(await save(), isNull);
      expect(repo.security.single.accountId, 3);
      expect(repo.deliveries, isEmpty);
      expect(repo.loads, 1);
    });

    test('saves the paid date', () async {
      expect(await save(paidDate: DateTime(2026, 1, 2)), isNull);
      expect(repo.security.single.paidDate, DateTime(2026, 1, 2));
    });

    test('saves the deposit, then the delivery status', () async {
      expect(await save(deliveryStatus: DeliveryStatus.delivered), isNull);
      expect(repo.security, hasLength(1));
      expect(repo.deliveries, [DeliveryStatus.delivered]);
    });

    test('a failed deposit leaves the delivery status alone', () async {
      repo.securityError = 'low balance';
      expect(
        await save(deliveryStatus: DeliveryStatus.delivered),
        'low balance',
      );
      expect(repo.deliveries, isEmpty);
      expect(repo.loads, 0);
    });

    test('a failed delivery status says the deposit was saved', () async {
      repo.deliveryError = 'too early';
      expect(
        await save(deliveryStatus: DeliveryStatus.delivered),
        'Security deposit was updated, but the delivery status was not: too early',
      );
      expect(repo.loads, 1);
    });
  });

  group('collection', () {
    test('needs an account and starts on the latest allowed date', () {
      final controller = SecurityCollectionController(
        _booking(),
        today: DateTime(2026, 1, 4),
      );
      expect(controller.value, isNull);
      controller.selectAccount(_cash);
      expect(controller.value, (accountId: 3, paidDate: DateTime(2026, 1, 4)));
    });

    test('sends the picked date', () {
      final controller = SecurityCollectionController(
        _booking(),
        today: DateTime(2026, 1, 4),
      )..selectAccount(_cash);
      var notified = 0;
      controller
        ..addListener(() => notified++)
        ..setPaidDate(DateTime(2026, 1, 2));
      expect(controller.value, (accountId: 3, paidDate: DateTime(2026, 1, 2)));
      expect(notified, 1);
    });

    test('sends no date when booked today', () {
      final controller = SecurityCollectionController(
        _booking(),
        today: DateTime(2026, 1, 1),
      )..selectAccount(_cash);
      expect(controller.canEditDate, isFalse);
      expect(controller.value, (accountId: 3, paidDate: null));
    });
  });

  group('widgets', () {
    setUp(SecureActionAuthSessionManager.markVerified);

    Future<void> pump(
      WidgetTester tester,
      Widget child, {
      AccountsState accounts = const AccountsState.loaded([_cash, _bank]),
    }) async {
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<UserCubit>(create: (_) => _User()),
            BlocProvider<AccountsCubit>(create: (_) => _Accounts(accounts)),
            BlocProvider.value(value: bloc),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: Center(child: SizedBox(width: 460, child: child)),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> tap(WidgetTester tester, Finder finder) async {
      await tester.tap(finder);
      await tester.pumpAndSettle();
      // The bloc is created in setUp, so it runs outside the fake clock.
      await tester.runAsync(pumpEventQueue);
      await tester.pumpAndSettle();
    }

    bool isEnabled(WidgetTester tester, String label) => tester
        .widget<ButtonStyleButton>(
          find.ancestor(
            of: find.text(label),
            matching: find.bySubtype<ButtonStyleButton>(),
          ),
        )
        .enabled;

    void requirePassword() {
      SecureActionAuthSessionManager.reset();
      getIt.registerSingleton<IAuthRepository>(_Auth());
      addTearDown(() => getIt.unregister<IAuthRepository>());
    }

    Future<void> submitPassword(WidgetTester tester, String password) async {
      await tester.enterText(find.byType(TextField), password);
      await tap(tester, find.widgetWithText(ElevatedButton, 'Confirm'));
    }

    testWidgets('row marks an unpaid deposit as paid', (tester) async {
      await pump(tester, BookingSecurityAmountRow(booking: _booking()));
      expect(find.text('Click to mark as paid'), findsOneWidget);
      await tap(tester, find.text('Unpaid'));
      expect(find.textContaining('Paid on'), findsOneWidget);
      expect(repo.security, isEmpty);
      await tap(tester, find.text('Mark paid'));
      final call = repo.security.single;
      expect((call.isPaid, call.accountId), (true, 3));
      expect(call.paidDate, isNotNull);
      expect(tester.takeException(), isNull);
    });

    testWidgets('row saves the picked paid date', (tester) async {
      // The test font is wide enough to overflow the picker's month title.
      tester.platformDispatcher.textScaleFactorTestValue = 0.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      // The refund on 3 January ends the allowed dates, whatever today is.
      await pump(
        tester,
        BookingSecurityAmountRow(booking: _booking(hasRefund: true)),
      );
      await tap(tester, find.text('Unpaid'));
      await tap(tester, find.textContaining('Paid on'));
      await tap(
        tester,
        find.descendant(
          of: find.byType(KeyboardNavigableDatePicker),
          matching: find.text('2'),
        ),
      );
      await tap(tester, find.text('Mark paid'));
      expect(repo.security.single, (
        isPaid: true,
        accountId: 3,
        paidDate: DateTime(2026, 1, 2),
      ));
    });

    testWidgets('row needs an account when there is no default', (
      tester,
    ) async {
      await pump(
        tester,
        BookingSecurityAmountRow(booking: _booking()),
        accounts: const AccountsState.loaded([_bank]),
      );
      await tap(tester, find.text('Unpaid'));
      expect(isEnabled(tester, 'Mark paid'), isFalse);
      await tap(tester, find.byType(AccountSelectionField));
      await tap(tester, find.text('Bank').last);
      expect(isEnabled(tester, 'Mark paid'), isTrue);
      await tap(tester, find.text('Mark paid'));
      expect(repo.security.single.accountId, 4);
    });

    testWidgets('row cannot mark paid when accounts fail to load', (
      tester,
    ) async {
      await pump(
        tester,
        BookingSecurityAmountRow(booking: _booking()),
        accounts: const AccountsState.error('offline'),
      );
      await tap(tester, find.text('Unpaid'));
      expect(isEnabled(tester, 'Mark paid'), isFalse);
    });

    testWidgets('row opens only after the right password', (tester) async {
      requirePassword();
      await pump(tester, BookingSecurityAmountRow(booking: _booking()));
      await tap(tester, find.text('Unpaid'));
      expect(find.text('Mark paid'), findsNothing);

      await submitPassword(tester, 'wrong');
      expect(find.text('Secret Password'), findsOneWidget);
      expect(find.text('Mark paid'), findsNothing);

      await submitPassword(tester, 'right');
      expect(find.text('Secret Password'), findsNothing);
      await tap(tester, find.text('Mark paid'));
      expect(repo.security.single.isPaid, isTrue);
    });

    testWidgets('row asks before marking a deposit unpaid', (tester) async {
      await pump(
        tester,
        BookingSecurityAmountRow(booking: _booking(isPaid: true)),
      );
      expect(find.text('Unpaid'), findsNothing);
      expect(find.text('Click to mark as unpaid'), findsOneWidget);
      await tap(tester, find.text('Security amount'));
      expect(repo.security, isEmpty);
      await tap(tester, find.text('Mark unpaid'));
      expect(repo.security.single, (
        isPaid: false,
        accountId: null,
        paidDate: null,
      ));
    });

    for (final booking in [
      _booking(bookingStatus: BookingStatus.completed),
      _booking(deliveryStatus: DeliveryStatus.cancelled),
    ]) {
      testWidgets(
        'row is view-only: ${booking.bookingStatus.label}, ${booking.deliveryStatus.label}',
        (tester) async {
          await pump(tester, BookingSecurityAmountRow(booking: booking));
          expect(find.text('Unpaid'), findsOneWidget);
          expect(find.byType(InkWell), findsNothing);
          expect(find.textContaining('Click to'), findsNothing);
        },
      );
    }

    testWidgets('row stays paid after a refund', (tester) async {
      await pump(
        tester,
        BookingSecurityAmountRow(
          booking: _booking(isPaid: true, hasRefund: true),
        ),
      );
      expect(find.textContaining('Click to'), findsNothing);
      expect(find.byIcon(Icons.chevron_right), findsNothing);
      await tap(tester, find.text('Security amount'));
      expect(find.byType(AlertDialog), findsNothing);
      expect(repo.security, isEmpty);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
    });

    Future<void> chooseStatus(
      WidgetTester tester,
      DeliveryStatus status, {
      BookingDetailsEntity? booking,
      AccountsState accounts = const AccountsState.loaded([_cash, _bank]),
    }) async {
      await pump(
        tester,
        BookingDetailsHeaderSection(booking: booking ?? _booking()),
        accounts: accounts,
      );
      await tap(tester, find.byType(PopupMenuButton<DeliveryStatus>));
      await tap(
        tester,
        find.byWidgetPredicate(
          (w) => w is PopupMenuItem<DeliveryStatus> && w.value == status,
        ),
      );
    }

    testWidgets('status change without collecting only moves the status', (
      tester,
    ) async {
      await chooseStatus(tester, DeliveryStatus.delivered);
      expect(find.textContaining('is unpaid'), findsOneWidget);
      await tap(tester, find.text('Confirm'));
      expect(repo.security, isEmpty);
      expect(repo.deliveries, [DeliveryStatus.delivered]);
    });

    testWidgets('collecting keeps the chosen account when re-ticked', (
      tester,
    ) async {
      await chooseStatus(tester, DeliveryStatus.delivered);
      final collected = find.text('Did you receive it?');
      await tap(tester, collected);
      await tap(tester, find.byType(AccountSelectionField));
      await tap(tester, find.text('Bank').last);
      await tap(tester, collected);
      await tap(tester, collected);
      await tap(tester, find.text('Confirm'));
      expect(repo.security.single.accountId, 4);
      expect(repo.deliveries, [DeliveryStatus.delivered]);
      expect(tester.takeException(), isNull);
    });

    testWidgets('collecting waits for an account', (tester) async {
      await chooseStatus(
        tester,
        DeliveryStatus.delivered,
        accounts: const AccountsState.error('offline'),
      );
      final collected = find.text('Did you receive it?');
      await tap(tester, collected);
      expect(isEnabled(tester, 'Confirm'), isFalse);
      // The status can still be changed without collecting.
      await tap(tester, collected);
      expect(isEnabled(tester, 'Confirm'), isTrue);
    });

    testWidgets('collecting needs the password', (tester) async {
      bool? isTicked() =>
          tester.widget<CheckboxListTile>(find.byType(CheckboxListTile)).value;

      requirePassword();
      await chooseStatus(tester, DeliveryStatus.delivered);
      await tap(tester, find.text('Did you receive it?'));
      await tap(tester, find.widgetWithText(OutlinedButton, 'Cancel'));
      expect(isTicked(), isFalse);

      await tap(tester, find.text('Did you receive it?'));
      await submitPassword(tester, 'right');
      expect(isTicked(), isTrue);
      await tap(tester, find.text('Confirm'));
      expect(repo.security.single.accountId, 3);
      expect(repo.deliveries, [DeliveryStatus.delivered]);
    });

    testWidgets('cancelling the dialog changes nothing', (tester) async {
      await chooseStatus(tester, DeliveryStatus.delivered);
      await tap(tester, find.text('Cancel'));
      expect(repo.deliveries, isEmpty);
    });

    testWidgets('no reminder for a paid deposit', (tester) async {
      await chooseStatus(
        tester,
        DeliveryStatus.delivered,
        booking: _booking(isPaid: true),
      );
      expect(find.textContaining('is unpaid'), findsNothing);
      await tap(tester, find.text('Confirm'));
      expect(repo.deliveries, [DeliveryStatus.delivered]);
    });

    testWidgets('a cancelled booking only gets the warning', (tester) async {
      await chooseStatus(
        tester,
        DeliveryStatus.delivered,
        booking: _booking(deliveryStatus: DeliveryStatus.cancelled),
      );
      expect(find.textContaining('is unpaid'), findsOneWidget);
      expect(find.text('Did you receive it?'), findsNothing);
    });
  });
}
