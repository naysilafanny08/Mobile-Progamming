import 'package:flutter/material.dart';
import 'package:project/pertemuan11/dashboard_page.dart';
import 'package:project/pertemuan11/login_page.dart';
import 'package:project/pertemuan11/session_model.dart';
import 'package:provider/provider.dart';

class MyApp11 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 1. Letakkan Provider di paling atas widget pertemuan 11
    return ChangeNotifierProvider(
      create: (context) => SessionModel()..loadSession(),
      child: MaterialApp(
        title: 'Flutter Session Management',
        debugShowCheckedModeBanner: false,
        // 2. Gunakan builder untuk membuat BuildContext baru yang berada di bawah Provider
        builder: (context, child) {
          return Consumer<SessionModel>(
            builder: (context, sessionModel, child) {
              if (sessionModel.isLoggedIn) {
                return DashboardPage();
              } else {
                return LoginPage();
              }
            },
          );
        },
      ),
    );
  }
}