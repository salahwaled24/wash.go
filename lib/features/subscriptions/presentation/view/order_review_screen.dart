import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/widget/custom_dialog.dart';
import 'package:user_wash_go/features/layout/presentation/manager/vehicles_cubit/vehicles_cubit.dart';
import 'package:user_wash_go/core/utils/app_colors.dart';
import 'package:user_wash_go/core/utils/app_radius.dart';
import 'package:user_wash_go/core/utils/app_spacing.dart';
import 'package:user_wash_go/core/utils/app_text_style.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/widget/info_chip_widget.dart';
import '../../../../core/manager/cart_cubit/cart_cubit.dart';
import '../../../../core/manager/cart_cubit/cart_state.dart';
import '../../../layout/presentation/manager/layout_cubit/layout_cubit.dart';
import '../widgets/date_time_picker_widget.dart';
import '../widgets/order_review/empty_cart_body.dart';
import '../widgets/order_review/package_item_row.dart';
import '../widgets/order_review/vehicles_section.dart';

class OrderReviewScreen extends StatefulWidget {
  final bool fromCart;

  const OrderReviewScreen({super.key, this.fromCart = false});

  @override
  State<OrderReviewScreen> createState() => _OrderReviewScreenState();
}

class _OrderReviewScreenState extends State<OrderReviewScreen> {
  DateTime? _selectedDateTime;

  @override
  void initState() {
    super.initState();
    context.read<VehiclesCubit>().fetchInitialVehicles();
  }

  void _onEditVehicleTap() {
    if (widget.fromCart) {
      context.read<LayoutCubit>().changeTab(3);
    } else {
      Navigator.popUntil(context, ModalRoute.withName(PagesRoute.layout));
    }
  }

  void _onDeleteOrderTap() {
    final localizations = AppLocalizations.of(context)!;
    showAppConfirmDialog(
      context,
      message: localizations.deleteOrderConfirmation,
      onConfirm: () {
        context.read<CartCubit>().clearCart();
        if (widget.fromCart) {
          context.read<LayoutCubit>().changeTab(0);
        } else {
          Navigator.pop(context);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return BlocBuilder<CartCubit, CartState>(
      builder: (context, cartState) {
        if (!cartState.hasOrder) {
          return SafeArea(
            child: Scaffold(
              backgroundColor: AppColors.semiWhiteColor,
              body: const EmptyCartBody(),
            ),
          );
        }

        final subscription = cartState.currentOrder!;

        return SafeArea(
          child: Scaffold(
            backgroundColor: AppColors.semiWhiteColor,
            appBar: !widget.fromCart
                ? AppBar(
                    backgroundColor: AppColors.whiteColor,
                    elevation: 0,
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
                          localizations.orderReview,
                          style: AppTextStyles.inter400_16.copyWith(
                            color: AppColors.scanderyColor,
                            fontSize: 21,
                          ),
                        ),
                      ],
                    ),
                  )
                : null,
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: AppSpacing.s20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const InfoChipWidget(
                        label: "Riyadh , Okaz.3092",
                        icon: Icons.location_on,
                      ),
                      _buildSectionTitle(localizations.services),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  _buildCardContainer(
                    child: PackageItemRow(
                      subscription: subscription,
                      onDeleteTap: _onDeleteOrderTap,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  _buildSectionTitle(localizations.vehicles),
                  const SizedBox(height: AppSpacing.s12),
                  _buildCardContainer(
                    child: VehiclesSection(onEditTap: _onEditVehicleTap),
                  ),
                  const SizedBox(height: AppSpacing.s20),
                  _buildSectionTitle(localizations.dayAndDate),
                  const SizedBox(height: AppSpacing.s12),
                  _buildCardContainer(
                    child: DateTimePickerWidget(
                      onDateTimeChanged: (dateTime) {
                        setState(() => _selectedDateTime = dateTime);
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s24),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          PagesRoute.orderCompletion,
                          arguments: subscription,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.scanderyColor,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.s4,
                          horizontal: AppSpacing.s40,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r24),
                        ),
                      ),
                      child: Text(
                        localizations.continueButton,
                        style: AppTextStyles.inter400_16.copyWith(
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Text(
        title,
        style: AppTextStyles.inter400_16.copyWith(
          color: AppColors.scanderyColor,
        ),
      ),
    );
  }

  Widget _buildCardContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.r8),
      ),
      child: child,
    );
  }
}
