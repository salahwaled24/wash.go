import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/service/localization_service.dart';
import '../widgets/home/banner_list_widget.dart';
import '../widgets/home/packages_list_widget.dart';
import '../widgets/home/search_location_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Directionality(
          textDirection: localeProvider.locale == Locale("ar")
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              SearchLocationWidget(),
              SizedBox(height: 16.h),
              BannerListWidget(),
              SizedBox(height: 24.h),
              PackagesListWidget(),
              SizedBox(height: 8.h), // padding for bottom nav
            ],
          ),
        ),
      ),
    );
  }
}
