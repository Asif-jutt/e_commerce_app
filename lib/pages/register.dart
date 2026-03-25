import 'package:flutter/material.dart';
import '../widgets/drawer.dart';
import '../widgets/navigationbar.dart';
import '../widgets/register_widget.dart';
class RegisterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: RegisterBody(),
      drawer: AppDrawer(),
      bottomNavigationBar: BottomNavigation(),
    );
  }
}