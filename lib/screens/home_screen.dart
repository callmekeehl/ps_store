import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ps_store/constants/colors.dart';
import 'package:ps_store/utils/screen_size.dart';
import 'package:ps_store/widgets/appbar_button_widget.dart';
import 'package:ps_store/widgets/console_card.dart';
import 'package:ps_store/widgets/controller_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Rebuild when tab changes to update icon colors
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // List of SVG icon paths
    final List<String> tabIcons = [
      "assets/icons/tone.svg",
      "assets/icons/controller.svg",
      "assets/icons/console.svg",
      "assets/icons/mouse.svg",
    ];

    // Controller image list paths
    List<String> contList = [
      "assets/images/img1.webp",
      "assets/images/img2.webp",
      "assets/images/img3.webp",
      "assets/images/img5.png"
    ];

    // Controller card list
    List<Widget> ctList = [
      ControllerCard(image: contList[0]),
      ControllerCard(image: contList[1]),
      ControllerCard(image: contList[2]),
      ControllerCard(image: contList[3]),

    ];

    // Console image list path
    List<String> consoleList = [
      "assets/images/ps1.webp",
      "assets/images/ps2.png",
      "assets/images/ps3.webp",
    ];

    // console list
    List<Widget> cslList = [
      ConsoleCard(image: consoleList[0]),
      ConsoleCard(image: consoleList[1]),
      ConsoleCard(image: consoleList[2]),

    ];

    // Tab Container
    Widget _buildTab(String icon, int index){
      return Container(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: index==0||index==3? 30 : 0),
        height: AppMedia.height(context) * 0.1,
        width: AppMedia.width(context) * 0.25,
        decoration: BoxDecoration(
          color: cardColor,
            gradient: _tabController.index == index? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  lightBlue,
                  blueColor
                ]
            ) : null,
            borderRadius: BorderRadius.circular(20)
        ),
        child: SvgPicture.asset(icon, color: _tabController.index == index? Colors.white: mygrey, height: index == 1|| index==2? 50 : 30,),
      );
    }
    // Tab list
    List <Widget> _tabList = [
      _buildTab(tabIcons[0], 0),
      _buildTab(tabIcons[1], 1),
      _buildTab(tabIcons[2], 2),
      _buildTab(tabIcons[3], 3),

    ];

    return Scaffold(
      backgroundColor: blackColor,
      body: Stack(
        children: [
          // Black background Container
          Container(
            color: blackColor,
          ),

          // Blue background container
          Positioned(
            left: AppMedia.width(context) * 0.58,
            bottom: AppMedia.height(context) * 0.2,
            child: Container(
              height: AppMedia.height(context),
              width: AppMedia.width(context),
              decoration: BoxDecoration(
                color: blueColor,
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    lightBlue,
                    blueColor,
                  ],
                ),
              ),
            ),
          ),

          // Appbar container row
          Positioned(
            top: AppMedia.height(context) * 0.08,
            left: AppMedia.width(context) * 0.05,
            child: Container(
              width: AppMedia.width(context) * 9 / 10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Menu button
                  AppbarButtonWidget(icon: "assets/icons/menu.svg"),
                  // Cart button
                  AppbarButtonWidget(icon: "assets/icons/cart.svg"),
                ],
              ),
            ),
          ),

          // Header texts
          Positioned(
            top: AppMedia.height(context) * 0.2,
            left: AppMedia.width(context) * 0.06,
            child: Container(
              height: AppMedia.height(context) * 0.1,
              width: AppMedia.width(context) * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Featured text
                  Text(
                    "Featured",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontFamily: "dienstag",
                      height: 0.6,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.3,
                    ),
                  ),
                  // Products text
                  Text(
                    'Products',
                    style: TextStyle(
                      letterSpacing: 2,
                      fontFamily: "Dienstag",
                      fontSize: 33,
                      fontWeight: FontWeight.bold,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 1
                        ..color = Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // TabBar and TabBarView
          Positioned(
            top: AppMedia.height(context) * 0.3,
            bottom: AppMedia.height(context) * 0.2,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // TabBar inside Container
                Container(
                  height: AppMedia.height(context) * 0.1,
                  width: AppMedia.width(context),
                  child: TabBar(
                    isScrollable: true,
                    controller: _tabController,
                    labelColor: Colors.white,
                    unselectedLabelColor: mygrey,
                    indicatorColor: blueColor,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicatorWeight: 3.0,
                    dividerColor: Colors.transparent,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          lightBlue,
                          blueColor,
                        ],
                      ),
                    ),
                    tabs: _tabList,
                  ),
                ),
                // TabBarView
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      Center(
                        child: Text(
                          'Settigns',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontFamily: "dienstag",
                          ),
                        ),
                      ),
                      // Controller product
                      Container(
                        child: ListView.builder(
                          itemCount: ctList.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index){
                              return ctList[index];
                            }
                        ),
                      ),
                      // Console product
                      Container(
                        child: ListView.builder(
                            itemCount: cslList.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index){
                              return cslList[index];
                            }
                        ),
                      ),
                      Center(
                        child: Text(
                          'Mouse Products',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontFamily: "dienstag",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),


              ],
            ),
          ),

          // fake navbar
          Positioned(
            bottom: AppMedia.height(context) * 0.05,
              left: AppMedia.width(context) * 0.1,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                height: AppMedia.height(context) * 0.08,
                width: AppMedia.width(context) * 0.8,
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.grey.shade800
                  )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: AppMedia.height(context) * 0.06,
                      width: AppMedia.width(context) * 0.3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue,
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
                        children: [
                          SvgPicture.asset("assets/icons/home.svg", color: Colors.white, height: 50,),
                          Text("Home", style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: "dienstag"),)
                        ],
                      ),
                    ),
                    SvgPicture.asset("assets/icons/profile.svg", color: Colors.grey, height: 30,),
                    SvgPicture.asset("assets/icons/settings.svg", color: Colors.grey, height: 30,),
                    SvgPicture.asset("assets/icons/bk2.svg", color: Colors.grey, height: 30,)

                  ],
                ),
              )
          )
        ],
      ),
    );
  }
}