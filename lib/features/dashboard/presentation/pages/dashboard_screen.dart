import 'dart:async';

import 'package:bookie_buddy_web/core/common/entities/user_entity/user_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/bloc/all_booking_bloc/all_booking_bloc.dart'
    as all_booking;
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_carousel_entity/desktop_dashboard_carousel_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/bloc/dashboard_bloc/dashboard_bloc.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/widgets/carousel_dashboard.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/widgets/dashboard_bookings_columns.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/widgets/dashboard_card.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:bookie_buddy_web/utils/network/dio_client/dio_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatefulWidget {
  final void Function(BookingListFilter statusTab)? onNavigateToBookings;

  const DashboardScreen({super.key, this.onNavigateToBookings});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  StreamSubscription<all_booking.AllBookingState>? _allBookingSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _allBookingSubscription = context
          .read<all_booking.AllBookingBloc>()
          .stream
          .listen((state) {
            if (!mounted) return;
            state.maybeMap(
              loaded: (_) {
                context.read<DashboardBloc>().add(
                  const DashboardEvent.loadDashboardData(useOldState: true),
                );
              },
              orElse: () {},
            );
          });
    });
  }

  @override
  void dispose() {
    _allBookingSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('Current used domain: ${DioClient.currentBaseUrl} ✅');
    final bloc = context.read<DashboardBloc>();

    return BlocListener<UserCubit, UserEntity?>(
      listener: (context, userState) {
        if (userState != null) {
          bloc.add(const DashboardEvent.loadDashboardData(useOldState: true));
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        body: _buildDesktopLayout(bloc),
      ),
    );
  }

  Widget _buildDesktopLayout(DashboardBloc bloc) {
    return Container(
      height: double.infinity,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DashboardHeader(),
              const SizedBox(height: 24),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    bloc.add(
                      const DashboardEvent.loadDashboardData(useOldState: true),
                    );
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DashboardCard(
                          title: 'Overview',
                          child: BlocBuilder<DashboardBloc, DashboardState>(
                            builder: (context, state) {
                              final carouselData = state.maybeMap(
                                loaded: (value) => value.carouselData,
                                orElse: () =>
                                    DesktopDashboardCarouselEntity.empty(),
                              );

                              return SizedBox(
                                height: 120,
                                child: CarouselDashboard(
                                  data: carouselData,
                                  onNavigateToBookings:
                                      widget.onNavigateToBookings,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Recent Bookings',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkSlate,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const DashboardBookingsColumns(),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
