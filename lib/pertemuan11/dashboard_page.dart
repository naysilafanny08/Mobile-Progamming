import 'package:flutter/material.dart';
import 'package:project/pertemuan11/login_page.dart';
import 'package:project/pertemuan11/session_model.dart';
import 'package:provider/provider.dart';

class DashboardPage extends StatelessWidget {
  void _logout(BuildContext context) {
    Provider.of<SessionModel>(context, listen: false).clearSession();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: Consumer<SessionModel>(
          builder: (context, sessionModel, child) {
            return Text('Selamat datang, ${sessionModel.username}!');
          },
        ),
      ),
    );
  }
}