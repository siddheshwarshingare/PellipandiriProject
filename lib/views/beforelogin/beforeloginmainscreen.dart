import 'package:flutter/material.dart';
import 'package:pellipandiri/connectionerror/connectionerrorscreen.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/network/connectivityservice.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';
import 'package:pellipandiri/views/blog/bloglistscreen.dart';
import 'package:pellipandiri/views/beforelogin/browseprofiles/browseprofilesbyscreen.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/beforelogin/home/beforeloginhomescreen.dart';
import 'package:pellipandiri/views/signin/loginscreen.dart';

class BLoginMainScreen extends StatefulWidget {
  const BLoginMainScreen({super.key});

  @override
  State<BLoginMainScreen> createState() => _BLoginMainScreenState();
}

class _BLoginMainScreenState extends State<BLoginMainScreen> {
  int _selectedIndex = 0;
  bool isInternetOff = true;

  late ConnectivityService _connectivityService;

  static final List<Widget> _widgetOptions = <Widget>[
    const BLoginHomeScreen(),
    const EventsScreen(),
    const LoginScreen(),
    const BlogsListScreen(),
    const BrowseProfileByScreen(),
  ];
  void _onItemTapped(int index) {
    debugPrint('_onItemTapped $index');
    if (index == 2) {
      debugPrint('_onItemTapped $index');
      Navigator.of(context).pushNamed(
        AppRoutes().login,
      );
      setState(() {
        _selectedIndex = 0;
      });
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('BLoginMainScreen');

    // Initialize the ConnectivityService
    _connectivityService = ConnectivityService(context);
  }

  @override
  void dispose() {
    // Dispose of the ConnectivityService to clean up resources
    _connectivityService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        debugPrint('On PopScope - Result: $result');
        setState(() {
          _selectedIndex = 0;
        });
      },
      child: PelliPandiriScaffold(
        body: isInternetOff
            ? _widgetOptions.elementAt(_selectedIndex)
            : const ConnectionErrorScreen(),
        onTap: _onItemTapped,
        selectedIndex: _selectedIndex,
      ),
    );
  }
}
