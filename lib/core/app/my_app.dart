import 'package:bookie_buddy_web/core/app/app_shell_screen.dart';
import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/common/entities/user_entity/user_entity.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/core/pwa/pwa_update_service.dart';
import 'package:bookie_buddy_web/core/pwa/update_available_dialog.dart';
import 'package:bookie_buddy_web/core/theme/app_theme.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/bloc/accounts_cubit/accounts_cubit.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/bloc/all_booking_bloc/all_booking_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_bloc/booking_details_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_payment_history_cubit/booking_details_payment_history_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_security_refund_history_cubit/booking_details_security_refund_history_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/bloc/booking_selection_cubit/booking_selection_cubit.dart';
import 'package:bookie_buddy_web/features/client/presentation/bloc/client_cubit/client_cubit.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/bloc/dashboard_bloc/dashboard_bloc.dart';
import 'package:bookie_buddy_web/features/global_search/presentation/bloc/global_search_bloc/global_search_bloc.dart';
import 'package:bookie_buddy_web/features/product/presentation/common/bloc/product_search_cubit/product_search_cubit.dart';
import 'package:bookie_buddy_web/features/product/presentation/common/bloc/select_product_bloc/select_product_bloc.dart';
import 'package:bookie_buddy_web/features/product/presentation/common/bloc/selected_products_cubit/selected_products_cubit.dart';
import 'package:bookie_buddy_web/features/product/presentation/stock_management/bloc/product_bloc/product_bloc.dart';
import 'package:bookie_buddy_web/features/product/presentation/stock_management/bloc/save_product_cubit/save_product_cubit.dart';
import 'package:bookie_buddy_web/features/product/presentation/stock_management/bloc/stock_management_cubit/stock_management_cubit.dart';
import 'package:bookie_buddy_web/features/sales/presentation/common/bloc/all_sales_bloc/all_sales_bloc.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/bloc/sales_details_bloc/sales_details_bloc.dart';
import 'package:bookie_buddy_web/features/shop/presentation/bloc/service_bloc/service_bloc.dart';
import 'package:bookie_buddy_web/features/shop/presentation/bloc/shop_list_bloc/shop_list_bloc.dart';
import 'package:bookie_buddy_web/features/splash/presentation/pages/splash_screen.dart';
import 'package:bookie_buddy_web/features/staff/presentation/bloc/staff_search_cubit/staff_search_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Lets any screen navigate the shell programmatically, e.g.
/// `appShellKey.currentState?.navigateTo(ShellTabId.newOrder)`.
final GlobalKey<AppShellScreenState> appShellKey =
    GlobalKey<AppShellScreenState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  /// Bumped on every shop switch; keys the shop-scoped providers.
  int _shopSession = 0;

  /// The shop the shop-scoped providers were built for.
  int? _shopId;

  /// Whether [user] is in a different shop than the providers were built
  /// for. The first shop seen (login, app start) only records it.
  bool _isShopSwitch(UserEntity? user) {
    final shopId = user?.shopDetails.id;
    if (shopId == null) return false;
    final switched = _shopId != null && _shopId != shopId;
    _shopId = shopId;
    return switched;
  }

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        PwaUpdateService.listenForUpdates(() {
          final ctx = navigatorKey.currentState?.overlay?.context;
          if (ctx != null) showUpdateAvailableDialog(ctx);
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // App-wide: the login, the user and their shops survive a shop switch.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(loginUseCase: getIt())),
        BlocProvider(
          create: (context) => UserCubit(
            getUser: getIt(),
            logout: getIt(),
            switchShop: getIt(),
            registerFCMToken: getIt(),
            userRepository: getIt(),
          )..loadUserIfNot(),
        ),
        BlocProvider(
          create: (context) =>
              ShopListBloc(getShops: getIt(), userRepo: getIt()),
        ),
      ],
      child: BlocListener<UserCubit, UserEntity?>(
        listenWhen: (_, user) => _isShopSwitch(user),
        listener: (_, _) => setState(() => _shopSession++),
        // Everything below holds one shop's data: a new key on a shop
        // switch recreates all of it, so nothing of the previous shop
        // (accounts, services, staff, lists…) stays cached.
        child: MultiBlocProvider(
          key: ValueKey(_shopSession),
          providers: [
            BlocProvider(
              create: (context) => AllBookingBloc(
                updateDeliveryStatus: getIt(),
                deleteBooking: getIt(),
                updateBookingStatus: getIt(),
                loadDesktopBookings: getIt(),
              ),
            ),
            BlocProvider(create: (context) => DetailsDrawerCubit()),
            BlocProvider(
              create: (context) => BookingDetailsBloc(
                getBooking: getIt(),
                updateDeliveryStatus: getIt(),
                updateBookingStatus: getIt(),
                updatePayment: getIt(),
                deletePayment: getIt(),
                cancelBooking: getIt(),
                deleteBooking: getIt(),
                addRefund: getIt(),
                deleteRefund: getIt(),
                updateSecurityRefund: getIt(),
                deleteSecurityRefundedPayment: getIt(),
                updatePartialReturn: getIt(),
              ),
            ),
            BlocProvider(
              create: (context) =>
                  GlobalSearchBloc(getGlobalSearchUseCase: getIt()),
            ),
            BlocProvider(
              create: (context) => SelectProductBloc(
                getAvailableProducts: getIt(),
                getProducts: getIt(),
                searchAndFilterProducts: getIt(),
              ),
            ),
            BlocProvider(
              create: (context) =>
                  ServiceBloc(getShopServices: getIt())
                    ..add(const ServiceEvent.loadServices()),
            ),
            BlocProvider(create: (context) => SelectedProductsCubit()),
            BlocProvider(
              create: (context) => DashboardBloc(
                getDashboardDesktopDataUseCase: getIt(),
                userCubit: context.read<UserCubit>(),
              )..add(const DashboardEvent.loadDashboardData()),
            ),
            BlocProvider(
              create: (context) => BookingDetailsPaymentHistoryCubit(),
            ),
            BlocProvider(
              create: (context) => BookingDetailsSecurityRefundHistoryCubit(),
            ),
            BlocProvider(
              create: (context) => ProductBloc(
                getProducts: getIt(),
                searchAndFilterProducts: getIt(),
              ),
            ),
            BlocProvider(
              create: (context) => StaffSearchCubit(getStaffs: getIt()),
            ),
            BlocProvider(
              create: (context) => SaveProductCubit(saveProduct: getIt()),
            ),
            BlocProvider(create: (context) => BookingSelectionCubit()),
            BlocProvider(
              create: (context) =>
                  ClientCubit(getClients: getIt(), getClientDetails: getIt()),
            ),
            BlocProvider(
              create: (context) => AccountsCubit(getAccounts: getIt()),
            ),
            BlocProvider(
              create: (context) =>
                  ProductSearchCubit(searchAllProductsUseCase: getIt()),
            ),
            BlocProvider(
              create: (context) => AllSalesBloc(getSalesUseCase: getIt()),
            ),
            BlocProvider(
              create: (context) => SalesDetailsBloc(
                getSaleDetailsUseCase: getIt(),
                deleteSaleUseCase: getIt(),
              ),
            ),
            BlocProvider(
              create: (context) => StockManagementCubit(
                getProducts: getIt(),
                deleteProduct: getIt(),
                searchAllProducts: getIt(),
                searchAndFilterProducts: getIt(),
              ),
            ),
          ],
          child: MaterialApp(
            title: 'Bookie Buddy',
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme(),
            themeMode: ThemeMode.light,
            locale: const Locale('en', 'US'), // 12-hour format
            localizationsDelegates: [
              ...PhoneFieldLocalization.delegates,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('en', 'US'), // English (12-hour format)
            ],
            builder: (context, child) {
              // Force minimum size at Material App level
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(
                    MediaQuery.of(context).size.width < 1280
                        ? 1280
                        : MediaQuery.of(context).size.width,
                    MediaQuery.of(context).size.height < 720
                        ? 720
                        : MediaQuery.of(context).size.height,
                  ),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
            home: const SplashScreen(),
          ),
        ),
      ),
    );
  }
}
