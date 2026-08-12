import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky/screens/complite_Tasks_Screen.dart';
import 'package:tasky/screens/home_screen.dart';
import 'package:tasky/screens/profile_screen.dart';
import 'package:tasky/screens/tasks_Screen.dart';

class Mainscreens extends StatefulWidget {
  final int? index;

  const Mainscreens({super.key, this.index});

  @override
  State<Mainscreens> createState() => _MainscreensState();
}

class _MainscreensState extends State<Mainscreens> {
  late int? _currentIndex = widget.index == null ? 0 : widget.index;

  List<Widget> _screens = [
    HomeScreen(),
    TasksScreen(),
    CompliteTasksScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex!,
        onTap: (int? index) {
          setState(() {
            _currentIndex = index ?? 0;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: _buildSvgPicture("lib/assist/home.svg", 0),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: _buildSvgPicture("lib/assist/paper.svg", 1),
            label: "To Do",
          ),
          BottomNavigationBarItem(
            icon: _buildSvgPicture("lib/assist/paperDone.svg", 2),
            label: "Completed",
          ),
          BottomNavigationBarItem(
            icon: _buildSvgPicture("lib/assist/person.svg", 3),
            label: "Profile",
          ),
        ],
      ),

      body: SafeArea(child: _screens[_currentIndex!]),
    );
  }

  SvgPicture _buildSvgPicture(String path, int index) => SvgPicture.asset(
    path,
    colorFilter: _currentIndex == index
        ? ColorFilter.mode(Color(0xff15B86C), BlendMode.srcIn)
        : ColorFilter.mode(Color(0xffC6C6C6), BlendMode.srcIn),
  );
}
