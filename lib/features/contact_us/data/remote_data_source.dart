import 'package:user_wash_go/core/network/api_client.dart';
import 'package:user_wash_go/features/contact_us/presentation/support_model.dart';
import 'package:user_wash_go/features/contact_us/presentation/view/support_response_model.dart';

class SupportRemoteDataSource {
  final ApiClient apiClient;

  SupportRemoteDataSource(this.apiClient);

  Future<SupportResponseModel> supportUs(SupportRequest model) {
    return apiClient.supportUs(model.toJson());
  }
}
