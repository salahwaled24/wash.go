import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/features/contact_us/presentation/view/contact_us_screen.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../core/routes/pages_route.dart';
import '../../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../../profile/presentation/cubit/profile_state.dart';
import '../../../../../core/di/injectable_initializer.dart';
import '../../../../../core/common/request_state.dart';
import '../../../../../core/session/session_manager.dart';
import '../../../../../core/service/localization_service.dart';

class LayoutDrawerWidget extends StatelessWidget {
  const LayoutDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Drawer(
      backgroundColor: AppColors.whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(24)),
      ),
      child: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          bloc: getIt.get<ProfileCubit>(),
          builder: (context, state) {
            final isGuest = state.requestState == RequestState.guest;
            return Column(
              children: [
                const SizedBox(height: 32),
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.blueColor.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Image.asset(
                          IconAssets.userIcon,
                          width: 80,
                          height: 80,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isGuest
                            ? localizations.guestLogin
                            : (state.profile?.fullName ?? ''),
                        style: AppTextStyles.inter600_18.copyWith(
                          color: AppColors.scanderyColor,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 48),

                if (!isGuest)
                  _buildDrawerItem(
                    title: localizations.profile,
                    icon: Icons.person_outline,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ContactUsScreen()),
                      );
                    },
                  ),

                _buildDrawerItem(
                  title: localizations.contactUs,
                  icon: Icons.headset_mic_outlined,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, PagesRoute.contactUs);
                  },
                ),

                _buildDrawerItem(
                  title: localizations.termsAndConditions,
                  icon: Icons.description_outlined,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, PagesRoute.termsAndConditions);
                  },
                ),

                const Spacer(),

                _buildLanguageItem(context, localizations),

                _buildDrawerItem(
                  title: isGuest ? localizations.login : localizations.logout,
                  icon: isGuest ? Icons.login : Icons.logout,
                  onTap: () async {
                    Navigator.pop(context);
                    if (isGuest) {
                      Navigator.pushNamed(context, PagesRoute.signIn);
                    } else {
                      await getIt.get<SessionManager>().logout();
                      getIt.get<ProfileCubit>().clearCache();
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        PagesRoute.signIn,
                        (route) => false,
                      );
                    }
                  },
                  isLogout: true,
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLanguageItem(
    BuildContext context,
    AppLocalizations localizations,
  ) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    final isArabic = localeProvider.locale.languageCode == 'ar';

    return InkWell(
      onTap: () {
        localeProvider.changeLocale(
          isArabic ? const Locale('en') : const Locale('ar'),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              isArabic ? 'En' : 'عربي',
              style: AppTextStyles.inter500_16.copyWith(
                color: AppColors.blueColor.withOpacity(0.5),
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            Text(
              localizations.changeLanguage,
              style: AppTextStyles.inter500_18.copyWith(
                color: AppColors.scanderyColor,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.language,
              color: AppColors.blueColor.withOpacity(0.3),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: AppTextStyles.inter500_18.copyWith(
                color: AppColors.scanderyColor,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 12),
            Icon(icon, color: AppColors.blueColor.withOpacity(0.3), size: 24),
          ],
        ),
      ),
    );
  }
}
