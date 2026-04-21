import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:user_wash_go/core/routes/pages_route.dart';
import 'package:user_wash_go/core/service/localization_service.dart';
import 'package:user_wash_go/core/service/screen_size.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:user_wash_go/core/service/shared_pref_helper.dart';

import 'core/di/injectable_initializer.dart';
import 'core/routes/routes_generator.dart';
import 'core/service/bloc_observer.dart';
import 'core/service/easy_loading_service.dart';
import 'core/session/session_manager.dart';
import 'core/utils/app_theme.dart';
import 'core/utils/constant_manager.dart';
import 'l10n/app_localizations.dart';

import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:device_preview/device_preview.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = MyBlocObserver();
  ConfigLoading().showLoading();

  await configureDependencies();
  await getIt.get<SessionManager>().init();

  bool? isFirstTime = await SharedPrefHelper.getBoolean(
    AppConstants.isFirstTime,
  );

  runApp(
    DevicePreview(
      enabled: true, // غيّرها لـ !kReleaseMode في الإنتاج
      builder: (context) => ChangeNotifierProvider(
        create: (context) => LocaleProvider(),
        child: MyApp(isFirstTime: isFirstTime ?? true),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;

  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        final localeProvider = context.watch<LocaleProvider>();

        return MaterialApp(
          debugShowCheckedModeBanner: false,

          // ✅ Device Preview support
          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),

          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          localeResolutionCallback: (locale, supportedLocales) {
            return localeProvider.locale;
          },

          themeMode: ThemeMode.light,

          initialRoute: !isFirstTime
              ? PagesRoute.onBoarding
              : (getIt.get<SessionManager>().isLoggedIn
                    ? PagesRoute.layout
                    : PagesRoute.signIn),

          onGenerateRoute: RoutesGenerator.onGenerateRoute,

          builder: (context, child) {
            ScreenSizeService.init(context);

            child = EasyLoading.init()(context, child);

            return DevicePreview.appBuilder(context, child!);
          },
        );
      },
    );
  }
}
