import 'package:flutter/material.dart';
import 'package:project/pertemuan9/page/datetime_page.dart';
import 'package:project/pertemuan9/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp3());
}

class MyApp3 extends StatefulWidget {
  const MyApp3({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp3> {
  final List<Widget> _page = [const ProfilePage(), const DatetimePage()];

  var currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _page[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            //Profile
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blue,
            ),

            //Date & Time Picker
            SalomonBottomBarItem(
              icon: const Icon(Icons.calendar_month),
              title: const Text("Date & Time"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}