import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/network/api_client.dart';
import 'package:user_wash_go/core/routes/pages_route.dart';
import 'package:user_wash_go/features/contact_us/data/cubit/support_cubit.dart';
import 'package:user_wash_go/features/contact_us/data/remote_data_source.dart';
import 'package:user_wash_go/features/contact_us/data/repositry/suppoert_repo.dart';
import 'package:user_wash_go/features/layout/presentation/manager/home_tab_cubit/home_cubit.dart';
import 'package:user_wash_go/features/layout/presentation/view/layout_screen.dart';
import 'package:user_wash_go/core/manager/cart_cubit/cart_cubit.dart';
import 'package:user_wash_go/features/onboarding/presentation/pages/onboarding_page.dart';

import '../../features/auth/presentation/manager/login_cubit/login_view_model.dart';
import '../../features/auth/presentation/manager/reset_password_cubit/reset_password_view_model.dart';
import '../../features/auth/presentation/manager/send_code_cubit/send_code_view_model.dart';
import '../../features/auth/presentation/manager/verify_code_cubit/verify_code_view_model.dart';
import '../../features/auth/presentation/screens/change_password.dart';
import '../../features/auth/presentation/screens/forget_password.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/manager/register_cubit/register_view_model.dart';
import '../../features/layout/presentation/manager/layout_cubit/layout_cubit.dart';
import '../../features/layout/presentation/manager/vehicles_cubit/vehicles_cubit.dart';
import '../../features/subscriptions/presentation/manager/subscriptions_cubit.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../features/profile/presentation/view/profile_screen.dart';
import '../../features/notifications/presentation/view/notifications_screen.dart';
import '../../features/layout/presentation/view/widgets/vehicle/add_car_form.dart';
import '../../features/contact_us/presentation/view/contact_us_screen.dart';
import '../../features/terms_conditions/presentation/view/terms_screen.dart';
import '../../features/subscriptions/presentation/view/rating_screen.dart';
import '../../features/subscriptions/presentation/view/package_details_screen.dart';
import '../../features/subscriptions/presentation/view/order_review_screen.dart';
import '../../features/subscriptions/presentation/view/order_completion_screen.dart';
import '../../features/layout/data/model/subscription_model.dart';
import '../di/injectable_initializer.dart';

class RoutesGenerator {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PagesRoute.onBoarding:
        return MaterialPageRoute(
          builder: (context) => const OnboardingPage(),
          settings: settings,
        );
      case PagesRoute.signIn:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt.get<LoginViewModel>(),
            child: const LoginScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.register:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt.get<RegisterViewModel>(),
            child: const RegisterScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.forgotPassword:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt.get<SendCodeViewModel>(),
            child: const ForgetPassword(),
          ),
          settings: settings,
        );
      case PagesRoute.otp:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt.get<VerifyCodeViewModel>(),
            child: const OtpScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.changePassword:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt.get<ResetPasswordViewModel>(),
            child: const ChangePassword(),
          ),
          settings: settings,
        );
      case PagesRoute.layout:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => LayoutCubit()),
              BlocProvider.value(value: getIt<ProfileCubit>()),
              BlocProvider.value(value: getIt<HomeCubit>()),
              BlocProvider.value(value: getIt<VehiclesCubit>()),
              BlocProvider.value(value: getIt<SubscriptionsCubit>()),
              BlocProvider.value(value: getIt<CartCubit>()),
            ],
            child: const LayoutScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.rating:
        return MaterialPageRoute(
          builder: (context) => const RatingScreen(),
          settings: settings,
        );
      case PagesRoute.profile:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: getIt.get<ProfileCubit>(),
            child: const ProfileScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.notifications:
        return MaterialPageRoute(
          builder: (context) => const NotificationsScreen(),
          settings: settings,
        );
      case PagesRoute.contactUs:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (_) => SupportCubit(
              SupportRepository(SupportRemoteDataSource(getIt<ApiClient>())),
            ),
            child: const ContactUsScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.addVehicle:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: getIt.get<VehiclesCubit>(),
            child: const AddCarForm(),
          ),
          settings: settings,
        );
      case PagesRoute.termsAndConditions:
        return MaterialPageRoute(
          builder: (context) => const TermsAndConditionsScreen(),
          settings: settings,
        );
      case PagesRoute.packageDetails:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: getIt<CartCubit>(),
            child: PackageDetailsScreen(
              subscription: settings.arguments as SubscriptionModel,
            ),
          ),
          settings: settings,
        );
      case PagesRoute.orderReview:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<VehiclesCubit>()),
              BlocProvider.value(value: getIt<CartCubit>()),
            ],
            child: const OrderReviewScreen(),
          ),
          settings: settings,
        );
      case PagesRoute.orderCompletion:
        return MaterialPageRoute(
          builder: (context) => OrderCompletionScreen(
            subscription: settings.arguments as SubscriptionModel,
          ),
          settings: settings,
        );
      default:
        return unDefinedRoute();
    }
  }
}

Route<dynamic> unDefinedRoute() {
  return MaterialPageRoute(
    builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Un defined route"),
          centerTitle: true,
        ),
        body: const Center(child: Text("Un defined route")),
      );
    },
  );
}
