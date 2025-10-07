import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:ps_store/constants/colors.dart';
import 'package:ps_store/screens/home_screen.dart';
import 'package:ps_store/utils/screen_size.dart';

class CustomNavbar extends StatefulWidget {
  const CustomNavbar({super.key});

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {
  int _selectedIndex = 0;
  List<Widget> _pageList = [
    HomeScreen(),
    Center(child: Text("Page 2"),),
    Center(child: Text("Page 3"),),
    Center(child: Text("Page 4"),),
  ];
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        body: _pageList[_selectedIndex],
        bottomNavigationBar: SafeArea(
            child: GNav(
              //rippleColor: Colors.grey[800], // tab button ripple color when pressed
              //hoverColor: Colors.grey[700], // tab button hover color
                haptic: true, // haptic feedback
                tabBorderRadius: 15,
                tabActiveBorder: Border.all(color: Colors.black, width: 1), // tab button border
                tabBorder: Border.all(color: Colors.grey, width: 1), // tab button border
                tabShadow: [BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 8)], // tab button shadow
                curve: Curves.easeOutExpo, // tab animation curves
                duration: Duration(milliseconds: 900), // tab animation duration
                gap: 8, // the tab button gap between icon and text
                color: Colors.grey[800], // unselected icon color
                activeColor: blueColor, // selected icon and text color
                iconSize: 24, // tab button icon size
                tabBackgroundColor: Colors.purple.withOpacity(0.1), // selected tab background color
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5), // navigation bar padding
                onTabChange: (index){
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                tabs: [
                  GButton(
                    icon: Icons.import_contacts_sharp,
                    text: 'Home',
                  ),
                  GButton(
                    icon: Icons.import_contacts_sharp,
                    text: 'Likes',
                  ),
                  GButton(
                    icon: Icons.import_contacts_sharp,
                    text: 'Search',
                  ),
                  GButton(
                    icon: Icons.import_contacts_sharp,
                    text: 'Profile',
                  ),
                ]
            )
        )
      );
  }
}
