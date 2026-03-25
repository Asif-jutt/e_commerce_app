import 'package:flutter/material.dart';
import '../widgets/drawer.dart';
import '../widgets/navigationbar.dart';
import '../widgets/search.dart';
import '../constants/variables.dart';
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Appstring.appName),
        actions: [
          IconButton(onPressed: () {
            Navigator.pushNamed(context, "/login");
          }, icon: Icon(Icons.login),tooltip: "Login"),
        ],
      ),
      body: MySearchBar(),
      drawer: AppDrawer(),
      bottomNavigationBar: BottomNavigation()
    );
  }
}
