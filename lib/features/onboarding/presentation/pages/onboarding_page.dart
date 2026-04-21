import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_wash_go/core/service/shared_pref_helper.dart';
import 'package:user_wash_go/core/utils/app_colors.dart';
import 'package:user_wash_go/core/utils/constant_manager.dart';
import 'package:user_wash_go/generated/l10n.dart';

import '../../../../core/routes/pages_route.dart';
import '../../../../core/session/session_manager.dart';
import '../../../../core/di/injectable_initializer.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/onboarding_cubit.dart';
import '../widgets/onboarding_item_widget.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: BlocConsumer<OnboardingCubit, OnboardingState>(
          listener: (context, state) async {
            if (state is OnboardingFinished) {
              await SharedPrefHelper.setDate(AppConstants.isFirstTime, false);
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, PagesRoute.signIn);
              }
            }
          },
          builder: (context, state) {
            final cubit = context.read<OnboardingCubit>();

            return Stack(
              children: [
                PageView(
                  controller: cubit.pageController,
                  onPageChanged: cubit.onPageChanged,
                  physics: const ClampingScrollPhysics(),
                  children: [
                    OnboardingItemWidget(
                      imagePath: 'assets/images/onBoarding1.png',
                      title: tr.onboardingTitle,
                      subtitle: tr.onboardingSubtitle,
                    ),
                    OnboardingItemWidget(
                      imagePath: 'assets/images/onBoarding2.png',
                      title: tr.onboardingTitle,
                      subtitle: tr.onboardingSubtitle,
                    ),
                  ],
                ),

                Positioned(
                  bottom: 50.h,
                  left: 24.w,
                  right: 24.w,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (cubit.currentPage == 1)
                          InkWell(
                            onTap: cubit.previousPage,
                            child: Text(
                              tr.previous,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: AppConstants.textFamily,
                                fontWeight: FontWeight.w400,
                                fontSize: 20.sp,
                              ),
                            ),
                          )
                        else
                          const SizedBox.shrink(),

                        InkWell(
                          onTap: cubit.nextPage,
                          child: Text(
                            tr.next,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
