import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../subscriptions/presentation/manager/subscriptions_cubit.dart';
import '../../../../subscriptions/presentation/manager/subscriptions_state.dart';
import '../../../../subscriptions/presentation/widgets/subscription_card.dart';
import '../../../../../core/routes/pages_route.dart';
import '../../../../../core/common/request_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubscriptionsTab extends StatefulWidget {
  const SubscriptionsTab({super.key});

  @override
  State<SubscriptionsTab> createState() => _SubscriptionsTabState();
}

class _SubscriptionsTabState extends State<SubscriptionsTab> {
  int _selectedTabIndex = 1; // Default to Current

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionsCubit>().initialize();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    // Removed BlocProvider. Global instance is provided at Layout level.
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(27.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.greyColor.withOpacity(0.05),
                    blurRadius: 10.r,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _buildToggleTab(
                    title: localizations.currentSubscriptions,
                    isSelected: _selectedTabIndex == 1,
                    onTap: () => setState(() => _selectedTabIndex = 1),
                  ),
                  _buildToggleTab(
                    title: localizations.previousSubscriptions,
                    isSelected: _selectedTabIndex == 0,
                    onTap: () => setState(() => _selectedTabIndex = 0),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Expanded(
            child: BlocBuilder<SubscriptionsCubit, SubscriptionsState>(
              buildWhen: (previous, current) {
                return previous.currentState != current.currentState ||
                    previous.allState != current.allState ||
                    previous.currentSubscriptions !=
                        current.currentSubscriptions ||
                    previous.allSubscriptions != current.allSubscriptions ||
                    previous.isGuest != current.isGuest;
              },
              builder: (context, state) {
                if (state.isGuest) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          localizations.pleaseLoginFirst,
                          style: AppTextStyles.inter600_18.copyWith(
                            color: AppColors.blackColor,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, PagesRoute.signIn);
                          },
                          child: Text(localizations.login),
                        ),
                      ],
                    ),
                  );
                }

                final bool isCurrentTab = _selectedTabIndex == 1;
                final requestState = isCurrentTab
                    ? state.currentState
                    : state.allState;

                if (requestState == RequestState.loading ||
                    !state.isInitialized) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.scanderyColor,
                    ),
                  );
                }

                if (requestState == RequestState.loaded) {
                  final subscriptions = isCurrentTab
                      ? state.currentSubscriptions
                      : state.allSubscriptions;

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    itemCount: subscriptions.length,
                    itemBuilder: (context, index) {
                      return SubscriptionCard(
                        key: ValueKey(subscriptions[index].id),
                        subscription: subscriptions[index],
                        onRateTap: () {
                          Navigator.pushNamed(context, PagesRoute.rating);
                        },
                      );
                    },
                  );
                }
                return const Center(child: Text("Error loading subscriptions"));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleTab({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.scanderyColor : Colors.transparent,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Text(
            title,
            style: AppTextStyles.inter400_16.copyWith(
              color: isSelected ? AppColors.blueColor : AppColors.scanderyColor,
            ),
          ),
        ),
      ),
    );
  }
}
