import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'banner_item_widget.dart';

class BannerListWidget extends StatefulWidget {
  const BannerListWidget({super.key});

  @override
  State<BannerListWidget> createState() => _BannerListWidgetState();
}

class _BannerListWidgetState extends State<BannerListWidget> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: 3, // dummy data
          itemBuilder: (context, index, realIndex) {
            return const BannerItemWidget();
          },
          options: CarouselOptions(
            height: 0.22.sh,
            viewportFraction: .94,
            enlargeCenterPage: true, // "Production level" look
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
        // const SizedBox(height: 16),
        // Custom Dots Indicator
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: List.generate(
        //     3,
        //     (index) => AnimatedContainer(
        //       duration: const Duration(milliseconds: 300),
        //       margin: const EdgeInsets.symmetric(horizontal: 4),
        //       height: 8,
        //       width: _currentIndex == index ? 24 : 8,
        //       decoration: BoxDecoration(
        //         color: _currentIndex == index
        //             ? AppColors.primaryColor
        //             : AppColors.greyColor.withOpacity(0.3),
        //         borderRadius: BorderRadius.circular(4),
        //         boxShadow: _currentIndex == index
        //             ? [
        //                 BoxShadow(
        //                   color: AppColors.primaryColor.withOpacity(0.3),
        //                   blurRadius: 4,
        //                   offset: const Offset(0, 2),
        //                 ),
        //               ]
        //             : [],
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
