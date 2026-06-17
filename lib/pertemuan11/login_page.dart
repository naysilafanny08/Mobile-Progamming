import 'package:flutter/material.dart';
import 'package:project/pertemuan11/dashboard_page.dart';
import 'package:project/pertemuan11/session_model.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  void login(BuildContext context) async {
  String username = usernameController.text; // [cite: 731, 733]
  String password = passwordController.text; // [cite: 731, 734]

  if (username == 'admin' && password == 'admin123') { // [cite: 736]
    await Provider.of<SessionModel>(context, listen: false).saveSession(username); // [cite: 737, 738]
    
    // PERBAIKAN DI SINI: Bungkus DashboardPage dengan Provider saat berpindah halaman
    Navigator.pushReplacement( // [cite: 740]
      context, // [cite: 742]
      MaterialPageRoute(
        builder: (context) => ChangeNotifierProvider(
          create: (context) => SessionModel()..loadSession(),
          child: DashboardPage(),
        ),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar( // [cite: 745]
      SnackBar(content: Text('Username atau password salah')), // [cite: 747]
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => login(context),
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}