import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/notification_screen.dart';
import '../constants.dart';
import '../screens/profile_screen.dart';
import '../screens/newsfeed_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  String _getAppBarTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Fishbook';
      case 1:
        return 'notiFIHcation';
      case 2:
        return widget.username;
      default:
        return 'Fishbook';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 217, 192, 192),
      appBar: AppBar(
        shadowColor: const Color.fromARGB(255, 224, 138, 128),
        elevation: 2,
        title: CustomFont(
          text: _getAppBarTitle(),
          fontSize: ScreenUtil().setSp(25),
          color: FB_PRIMARY,
          fontFamily: 'Klavika',
        ),
      ),
      body: PageView(
        controller: _pageController,
        // 👇 CHANGES MADE HERE:
        // 1. Removed 'const' keyword before <Widget>
        children: <Widget>[
          const NewsFeedScreen(), // Added const here individually
          const NotificationScreen(), // Added const here individually
          // 2. Passed the username to ProfileScreen
          ProfileScreen(username: widget.username),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: FB_PRIMARY,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
