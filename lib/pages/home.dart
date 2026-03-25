import 'package:e_commerce_app/data/dummydata.dart';
import 'package:flutter/material.dart';
import '../constants/variables.dart';
import '../widgets/drawer.dart';
import '../widgets/navigationbar.dart';
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Appstring.appName),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(25),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            height: 150,
            color: Colors.cyan,
            child: Center(child: Text(Appstring.bannerName)),
          ),

          Container(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Chip(label: Text("Shoes")),
                Chip(label: Text("Clothes")),
                Chip(label: Text("Watches")),
              ],
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 3 / 4,
              ),
              itemCount: dummyproduct.length,
              itemBuilder: (context, index) {
                final product = dummyproduct[index];
                return Container(
                  margin: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.shade300, blurRadius: 5),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Image.asset(product.image, fit: BoxFit.cover),
                      ),
                      SizedBox(height: 5),
                      Text(
                        product.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("\$${product.price.toStringAsFixed(2)}"),
                      SizedBox(height: 5),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      drawer: AppDrawer(),
      bottomNavigationBar: BottomNavigation()
    );
  }
}
