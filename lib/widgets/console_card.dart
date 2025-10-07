import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ps_store/screens/console_detail_screen.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class ConsoleCard extends StatelessWidget {
  const ConsoleCard({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => ConsoleDetailScreen(image: image)));
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Stack(
          children: [
            // bg container
            Container(
              height: AppMedia.height(context) * 0.35,
              width: AppMedia.width(context) * 0.5,
            ),
            // rounded clipped container
            ClipPath(
              clipper: DiagonalCardClipper(),
              child: Container(
                height: AppMedia.height(context) * 0.35,
                width: AppMedia.width(context) * 0.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: cardColor,
                  border: Border.all(
                      color: Colors.grey.shade800
                  ),
                ),
              ),
            ),

            // Ps logo
            Positioned(
                top: AppMedia.height(context) * 0.01,
                left: AppMedia.width(context) * 0.25,
                child: Container(
                  height: AppMedia.height(context) * 0.05,
                  width: AppMedia.width(context) * 0.5,
                  child: SvgPicture.asset("assets/icons/ps_icon.svg", color: Colors.black,),
                )
            ),

            // Image Container
            Positioned(
                top: AppMedia.height(context) * 0.05,
                left: AppMedia.width(context) * 0.035,
                child: Hero(
                    tag: "img${image}",
                    child: Container(
                      height: AppMedia.height(context) * 0.25,
                      width: AppMedia.width(context) * 0.5,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(image))
                      ),
                    )
                )
            ),

            // info text
            Positioned(
                left: AppMedia.width(context) * 0.05,
                top: AppMedia.height(context) * 0.28,
                child: Container(
                  height: AppMedia.height(context) * 0.15,
                  width: AppMedia.width(context) * 0.4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("PlayStation 5", style: TextStyle(fontSize: 18, color: Colors.white, fontFamily: "dienstag", fontWeight: FontWeight.bold),),
                      RichText(

                        text: TextSpan(text: "Official Sony ", style: TextStyle(fontWeight: FontWeight.bold),
                            children: [
                              TextSpan(
                                  text: "console",
                                  style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w300)
                              )
                            ]
                        ),
                      )
                    ],
                  ),
                )
            )
          ],
        ),
      ),
    );
  }
}
class DiagonalCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Top-left corner
    path.moveTo(0, 50);

    // Top diagonal toward right
    path.lineTo(size.width - 50, 0);

    // Top-right corner
    path.lineTo(size.width, 0);

    // Down to bottom-right
    path.lineTo(size.width, size.height);

    // Bottom-left corner
    path.lineTo(0, size.height);

    // Close shape
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}