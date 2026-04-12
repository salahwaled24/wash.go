import 'package:injectable/injectable.dart';

import '../../../../core/network/api_client.dart';
import '../model/subscription_model.dart';

abstract class SubscriptionRemoteDataSource {
  Future<List<SubscriptionModel>> getSubscriptions(int page, int pageSize);
  Future<List<SubscriptionModel>> getCurrentSubscriptions();
}

@Injectable(as: SubscriptionRemoteDataSource)
class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  final ApiClient apiClient;

  SubscriptionRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<SubscriptionModel>> getSubscriptions(int page, int pageSize) {
    return apiClient.getSubscriptions(page, pageSize);
  }

  @override
  Future<List<SubscriptionModel>> getCurrentSubscriptions() {
    return apiClient.getCurrentSubscriptions();
  }
}
