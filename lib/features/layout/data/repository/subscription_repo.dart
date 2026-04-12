import 'package:injectable/injectable.dart';

import '../../../../core/common/result.dart';
import '../../../../core/network/api_execute.dart';
import '../data_source/subscription_remote_data_source.dart';
import '../model/subscription_model.dart';

abstract class SubscriptionRepository {
  Future<Result<List<SubscriptionModel>>> getSubscriptions(int page, int pageSize);
  Future<Result<List<SubscriptionModel>>> getCurrentSubscriptions();
}

@Injectable(as: SubscriptionRepository)
class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource remoteDataSource;

  SubscriptionRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<SubscriptionModel>>> getSubscriptions(int page, int pageSize) {
    return executeApi(() async {
      return await remoteDataSource.getSubscriptions(page, pageSize);
    });
  }

  @override
  Future<Result<List<SubscriptionModel>>> getCurrentSubscriptions() {
    return executeApi(() async {
      return await remoteDataSource.getCurrentSubscriptions();
    });
  }
}
