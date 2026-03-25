import 'package:flutter/material.dart';

abstract class ScreenSizeService {
  static late double width;
  static late double height;
  static const baseWidth = 430;
  static const baseHeight = 932;

  static void init(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
  }
}
