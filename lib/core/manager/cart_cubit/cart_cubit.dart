import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../features/layout/data/model/subscription_model.dart';
import '../../widget/dialog_utils.dart';
import '../../routes/pages_route.dart';
import 'cart_state.dart';

@lazySingleton
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  static CartCubit get(context) => BlocProvider.of(context);

  void addToCart(SubscriptionModel newOrder, BuildContext context) {
    if (state.hasOrder) {
      if (state.currentOrder?.id == newOrder.id) {
        // If it's literally the same order, just navigate
        Navigator.pushNamed(
          context,
          PagesRoute.orderReview,
        );
      } else {
        _showReplaceDialog(context, newOrder);
      }
    } else {
      emit(CartState(currentOrder: newOrder));
      Navigator.pushNamed(
        context,
        PagesRoute.orderReview,
      );
    }
  }

  void _showReplaceDialog(BuildContext context, SubscriptionModel newOrder) {
    DialogUtils.showMessage(
      context: context,
      message: "You already have an order. Do you want to replace it?",
      locale: Localizations.localeOf(context),
      postActionName: AppLocalizations.of(context)!.confirm,
      negativeActionName: AppLocalizations.of(context)!.cancel,
      postAction: () {
        emit(CartState(currentOrder: newOrder));
        Navigator.pushNamed(
          context,
          PagesRoute.orderReview,
        );
      },
    );
  }

  void clearCart() {
    emit(const CartState());
  }
}
