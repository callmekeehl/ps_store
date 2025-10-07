import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ps_store/constants/colors.dart';
import 'package:ps_store/utils/screen_size.dart';
import 'package:ps_store/widgets/detail_card.dart';

import '../widgets/appbar_button_widget.dart';

class ConsoleDetailScreen extends StatelessWidget {
  const ConsoleDetailScreen({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      body: Stack(
        children: [
          // Background controller
          Container(
            color: blackColor,
          ),
          // Blue Container
          Container(
            height: AppMedia.height(context) * 0.5,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
                color: blueColor,
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      lightBlue,
                      blueColor
                    ]
                )
            ),
          ),

          // Appbar container row
          Positioned(
            top: AppMedia.height(context) * 0.06,
            left: AppMedia.width(context) * 0.05,
            child: Container(
              width: AppMedia.width(context) * 9 / 10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Menu button
                  IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      icon: SvgPicture.asset("assets/icons/left.svg", color: Colors.white, height: 40, width: 40,)
                  ),
                  // Cart button
                  AppbarButtonWidget(icon: "assets/icons/cart.svg"),
                ],
              ),
            ),
          ),
          // Bookmark button
          Positioned(
              top: AppMedia.height(context) * 0.46,
              left: AppMedia.width(context) *0.1,
              child: AppbarButtonWidget(icon: "assets/icons/bk1.svg")
          ),
          // Text Column
          Positioned(
              top: AppMedia.height(context) * 0.15,
              left: AppMedia.width(context) * 0.06,
              child: Container(
                height: AppMedia.height(context) * 0.26,
                width: AppMedia.width(context) * 0.4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("CONSOLE", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),),
                    Text("PS5", style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w300),),
                    SizedBox(height: 30,),
                    Text("RELEASE", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),),
                    Text("Fall 2020", style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w300),),
                    SizedBox(height: 30,),
                    Text("PRICE", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),),
                    Text("\$350", style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w300),),
                  ],
                ),
              )
          ),

          // Image container
          Positioned(
              top: AppMedia.width(context) * 0.55,
              left: AppMedia.width(context) * 0.35,
              child: Hero(
                  tag: "img${image}",
                  child: Transform.rotate(angle: 0.5,
                      child: Container(
                        height: AppMedia.height(context) * 0.3,
                        width: AppMedia.width(context) * 0.7,
                        decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage(image), fit: BoxFit.contain)
                        ),
                      )
                  )
              )
          ),

          // Info container
          Positioned(
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 30),
                height: AppMedia.height(context) * 0.45,
                width: AppMedia.width(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("PlayStation 5", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: "dienstag", fontSize: 30),),
                    SizedBox(height: 10,),
                    Text("Sony's ninth-generation home video game console, with ray tracing for realistic graphics, and Tempest 3D Audio for immersive sound",
                      style: TextStyle(color: Colors.white, height: 1.6, fontSize: 15),
                    ),
                    SizedBox(height: 20,),

                    // Info icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DetailCard(icon: "assets/icons/ctdesign.svg", label: "Futuristic", text: "Design", color: controllerColor,),
                        DetailCard(icon: "assets/icons/micro.svg", label: "Built-in", text: "Microphone", color: blueColor)

                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DetailCard(icon: "assets/icons/pad.svg", label: "Haptic     ", text: "Feedback", color: dpadColor),
                        DetailCard(icon: "assets/icons/charge.svg", label: "Fast charge", text: "USB-C port", color: chargeColor)

                      ],
                    ),
                    SizedBox(height: 30,),
                    // bottom button
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        height: AppMedia.height(context) * 0.08,
                        width: AppMedia.width(context) * 0.7,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.grey.shade800
                          ),
                          borderRadius: BorderRadius.circular(20),
                          color: cardColor,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("\$350", style: TextStyle(color: Colors.white, fontSize: 25),),
                            Container(
                              height: AppMedia.height(context) * 0.06,
                              width: AppMedia.width(context) * 0.3,
                              decoration: BoxDecoration(
                                  color: blueColor,
                                  borderRadius: BorderRadius.circular(15),
                                  gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        lightBlue,
                                        blueColor
                                      ]
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text("Preorder", style: TextStyle(color: Colors.white, fontSize: 18),),
                                  SvgPicture.asset("assets/icons/right.svg", color: Colors.white,)
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              )
          ),
        ],
      ),
    );
  }
}
