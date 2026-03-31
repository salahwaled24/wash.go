import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/service/localization_service.dart';
import '../widgets/home/banner_list_widget.dart';
import '../widgets/home/packages_list_widget.dart';
import '../widgets/home/search_location_widget.dart';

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
            children: const [
              SizedBox(height: 8),
              SearchLocationWidget(),
              SizedBox(height: 16),
              BannerListWidget(),
              SizedBox(height: 24),
              PackagesListWidget(),
              SizedBox(height: 8), // padding for bottom nav
            ],
          ),
        ),
      ),
    );
  }
}
