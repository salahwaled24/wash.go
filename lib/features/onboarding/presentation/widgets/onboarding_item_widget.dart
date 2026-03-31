import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/constant_manager.dart';

class OnboardingItemWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const OnboardingItemWidget({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [Image.asset(
        width: double.infinity,
          height: double.infinity,
          imagePath,
          fit: BoxFit.fill,
        ),
        
        Container(
          color: Colors.black.withOpacity(0.5),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height*.16,
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style:  TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppConstants.textFamily,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style:  TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppConstants.textFamily,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
