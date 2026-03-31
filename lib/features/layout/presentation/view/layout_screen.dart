import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/core/utils/app_colors.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../core/routes/pages_route.dart';
import '../manager/layout_cubit/layout_cubit.dart';
import 'tabs/home_tab.dart';
import 'tabs/subscriptions_tab.dart';
import 'tabs/vehicles_tab.dart';
import 'widgets/bottom_nav_bar_widget.dart';
import 'widgets/layout_drawer_widget.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  static const List<Widget> _tabs = [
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

        return Scaffold(
          key: scaffoldKey,
          backgroundColor: AppColors.semiWhiteColor,
          appBar: _buildAppBar(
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
      leading: IconButton(
        onPressed: () {
          Navigator.pushNamed(context, PagesRoute.notifications);
        },
        icon: const Icon(
          Icons.notifications,
          color: AppColors.scanderyColor,
          size: 26,
        ),
        tooltip: localizations.notifications,
      ),
      title: Image.asset(ImageAssets.washLogo, height: 30),
      actions: [
        IconButton(
          onPressed: () => scaffoldKey.currentState?.openEndDrawer(),
          icon: const Icon(
            Icons.menu,
            color: AppColors.scanderyColor,
            size: 26,
          ),
          tooltip: localizations.menu,
        ),
      ],
    );
  }
}
