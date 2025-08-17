import 'package:coffe_app/util/coffe_type.dart';
import 'package:coffe_app/util/coffee_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List coffeType = [
    ['Cappuccino', true],
    ['Gold Blend', true],
    ['Black', true],
    ['Latte', true],
  ];
  void coffeeTypeSelected(int index) {
    setState(() {
      // This Loop Will Make every Selection False
      for (int i = 0; i < coffeType.length; i++) {
        coffeType[i][1] = false;
      }
      coffeType[index][1] = true;
    });
  }
  //Method for Coffe Type Selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Icon(Icons.menu),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 2.0),
            child: Icon(Icons.person),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notification',
          ),
        ],
      ),
      body: Column(
        children: [
          // Find The bEst Coffee for you Text Widget
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Text(
              'Find The Best Coffee For You',
              style: GoogleFonts.bebasNeue(fontSize: 50),
            ),
          ),
          SizedBox(height: 25),
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Find Your Coffee...',
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          //Horizontal List View Of Coffee Types
          Container(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: coffeType.length,
              itemBuilder: (context, index) {
                return CoffeType(
                  coffeeType: coffeType[index][0],
                  isSelected: coffeType[index][1],
                  onTap: () {
                    coffeeTypeSelected(index);
                  },
                );
              },

            ),
          ),
          //Horizontal List View of Coffee Tile
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                CoffeeTile(
                  imagepath: 'lib/assets/cof.jpg',
                  coffeName: 'Gold Blended',
                  coffeePrice: '12.00',
                ),
                CoffeeTile(
                  imagepath: 'lib/assets/nam.jpg',
                  coffeName: 'Black Coffee',
                  coffeePrice: '6.00',
                ),
                CoffeeTile(
                  imagepath: 'lib/assets/img.jpg',
                  coffeName: 'Latte',
                  coffeePrice: '4.00',
                ),
                CoffeeTile(
                  imagepath: 'lib/assets/coffee.jpg',
                  coffeName: 'Cappuccino',
                  coffeePrice: '8.00',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
