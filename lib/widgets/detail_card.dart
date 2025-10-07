import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class DetailCard extends StatelessWidget {
  const DetailCard({super.key, required this.icon, required this.label, required this.text, required this.color});
  final String icon;
  final String label;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppMedia.width(context) /2.5,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // icon container
          Container(
            height: AppMedia.height(context) * 0.06,
            width: AppMedia.width(context) * 0.16,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: cardColor,
                border: Border.all(
                  color: Colors.grey.shade800
                ),
                borderRadius: BorderRadius.circular(15)
            ),
            child: SvgPicture.asset(icon, color: color,),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),),
              Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300),)
            ],
          )
        ],
      ),
    );
  }
}
