import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/features/layout/presentation/manager/home_tab_cubit/home_cubit.dart';
import 'package:user_wash_go/features/layout/presentation/manager/home_tab_cubit/home_state.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../../core/common/request_state.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_text_style.dart';
import 'filter_bottom_sheet.dart';
import 'package_card_widget.dart';

class PackagesListWidget extends StatelessWidget {
  const PackagesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    // Removed BlocProvider. Global instance is provided at Layout level.
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localizations.packages,
                style: AppTextStyles.inter600_18.copyWith(
                  color: AppColors.scanderyColor,
                ),
              ),
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const FilterBottomSheet(),
                  );
                },
                child: ImageIcon(
                  AssetImage(IconAssets.filterIcon),
                  color: AppColors.scanderyColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state.status == RequestState.loading && state.subscriptions.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (state.status == RequestState.error && state.subscriptions.isEmpty) {
                return Center(
                  child: Text(
                    state.errorMessage ?? "Error",
                    style: AppTextStyles.inter400_14.copyWith(color: Colors.red),
                  ),
                );
              }

              if (state.subscriptions.isEmpty) {
                return const Center(child: Text("No packages available"));
              }

              return Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.subscriptions.length,
                    itemBuilder: (context, index) {
                      return PackageCardWidget(
                        subscription: state.subscriptions[index],
                      );
                    },
                  ),
                  if (state.isLoadingMore)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (state.hasMore && !state.isLoadingMore)
                    TextButton(
                      onPressed: () => context.read<HomeCubit>().loadMore(),
                      child: Text(localizations.loadMore),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
