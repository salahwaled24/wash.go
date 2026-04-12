import 'package:equatable/equatable.dart';
import '../../../features/layout/data/model/subscription_model.dart';

class CartState extends Equatable {
  final SubscriptionModel? currentOrder;

  bool get hasOrder => currentOrder != null;

  const CartState({this.currentOrder});

  @override
  List<Object?> get props => [currentOrder];
}
