import 'package:user_wash_go/features/contact_us/presentation/support_model.dart';

import '../remote_data_source.dart';

import '../../presentation/view/support_response_model.dart';

class SupportRepository {
  final SupportRemoteDataSource remoteDataSource;

  SupportRepository(this.remoteDataSource);

  Future<SupportResponseModel> supportUs(SupportRequest request) {
    return remoteDataSource.supportUs(request);
  }
}
