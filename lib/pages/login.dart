import 'package:flutter/material.dart';
import '../widgets/drawer.dart';
import '../widgets/navigationbar.dart';
import '../widgets/login_widget.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: LoginBody(),
      drawer: AppDrawer(),
      bottomNavigationBar: BottomNavigation(),
    );
  }
}