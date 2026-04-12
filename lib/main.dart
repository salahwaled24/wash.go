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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  ConfigLoading().showLoading();
  await configureDependencies();
  await getIt.get<SessionManager>().init();
  
  bool? isFirstTime = await SharedPrefHelper.getBoolean(AppConstants.isFirstTime);

  runApp(
    ChangeNotifierProvider(
      create: (context) => LocaleProvider(),
      child: MyApp(isFirstTime: isFirstTime ?? true),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    ScreenSizeService.init(context);
    final localeProvider = context.watch<LocaleProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: localeProvider.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: ThemeMode.light,
      initialRoute: !isFirstTime
          ? PagesRoute.onBoarding 
          : (getIt.get<SessionManager>().isLoggedIn
              ? PagesRoute.layout 
              : PagesRoute.signIn),
      onGenerateRoute: RoutesGenerator.onGenerateRoute,
      builder: (context, child) {
        ScreenSizeService.init(context);
        return Directionality(
            textDirection: localeProvider.locale.languageCode == 'ar'
                ? TextDirection.ltr
                : TextDirection.rtl,
            child: EasyLoading.init()(context, child));
      },
      theme: theme(),
    );
  }
}
