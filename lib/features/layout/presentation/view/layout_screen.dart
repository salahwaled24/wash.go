import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/service/localization_heleper.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/core/utils/app_colors.dart';
import 'package:user_wash_go/features/layout/presentation/manager/home_tab_cubit/home_cubit.dart';
import 'package:user_wash_go/features/subscriptions/presentation/view/order_review_screen.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../core/routes/pages_route.dart';
import '../../../../core/session/session_manager.dart';
import '../../../../core/di/injectable_initializer.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../manager/layout_cubit/layout_cubit.dart';
import '../manager/vehicles_cubit/vehicles_cubit.dart';
import 'tabs/home_tab.dart';
import 'tabs/subscriptions_tab.dart';
import 'tabs/vehicles_tab.dart';
import 'widgets/bottom_nav_bar_widget.dart';
import 'widgets/layout_drawer_widget.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
    context.read<HomeCubit>().fetchInitialPackages();
    context.read<VehiclesCubit>().fetchInitialVehicles();
  }

  static const List<Widget> _tabs = [
    OrderReviewScreen(fromCart: true),
    SubscriptionsTab(),
    HomeTab(),
    VehiclesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return BlocBuilder<LayoutCubit, LayoutState>(
      builder: (context, state) {
        final cubit = LayoutCubit.get(context);

        return WillPopScope(
          onWillPop: () async {
            SystemNavigator.pop();
            return false;
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: AppColors.semiWhiteColor,
            appBar: state.currentIndex == 3
                ? AppBar(
                    backgroundColor: AppColors.whiteColor,
                    elevation: 0,
                    actions: const [SizedBox()],
                    leading: InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.scanderyColor,
                      ),
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          context.l10n.vehicles,
                          style: AppTextStyles.inter400_16.copyWith(
                            color: AppColors.scanderyColor,
                            fontSize: 21,
                          ),
                        ),
                      ],
                    ),
                  )
                : _buildAppBar(
              context,
              scaffoldKey: scaffoldKey,
              currentIndex: state.currentIndex,
            ),
            endDrawer: const LayoutDrawerWidget(),
            body: IndexedStack(index: state.currentIndex, children: _tabs),
            bottomNavigationBar: BottomNavBarWidget(
              currentIndex: state.currentIndex,
              onTap: cubit.changeTab,
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context, {
    required GlobalKey<ScaffoldState> scaffoldKey,
    required int currentIndex,
  }) {
    final localizations = AppLocalizations.of(context)!;
    return AppBar(
      backgroundColor: AppColors.semiWhiteColor,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leading:currentIndex==2? IconButton(
        onPressed: () {
          if (getIt.get<SessionManager>().isGuest) {
            Navigator.pushNamed(context, PagesRoute.signIn);
            return;
          }
          Navigator.pushNamed(context, PagesRoute.notifications);
        },
        icon: const Icon(
          Icons.notifications,
          color: AppColors.scanderyColor,
          size: 26,
        ),
        tooltip: localizations.notifications,
      ):SizedBox(),
      title: Image.asset(ImageAssets.washLogo, height: 30),
      actions: [
        currentIndex==2?  IconButton(
          onPressed: () => scaffoldKey.currentState?.openEndDrawer(),
          icon: const Icon(
            Icons.menu,
            color: AppColors.scanderyColor,
            size: 26,
          ),
          tooltip: localizations.menu,
        ):SizedBox(),
      ],
    );
  }
}
