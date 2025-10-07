import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class AppbarButtonWidget extends StatelessWidget {
  const AppbarButtonWidget({super.key, required this.icon});
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      height: AppMedia.height(context) * 0.08,
      width: AppMedia.width(context) * 0.14,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: blackColor,
          border: Border.all(
              color: Colors.grey.withOpacity(0.5),
              width: 0.5
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black,
                offset: Offset(0, 2),
                blurRadius: 5,
              spreadRadius: 1
            )
          ]
      ),
      child: SvgPicture.asset(icon, color: mygrey,),
    );
  }
}
