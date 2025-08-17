import 'package:flutter/material.dart';

class CoffeeTile extends StatelessWidget {
  final String imagepath;
  final String coffeName;
  final String coffeePrice;
   CoffeeTile({super.key,
    required this.coffeePrice,
    required this.coffeName,
    required this.imagepath,
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, bottom: 25),
      child: Container(
        padding: const EdgeInsets.all(12),
        width: 200,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.black54,
        ),
        child: Column(
          children: [
            //Coffee Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              // child: Image.asset('lib/assets/cof.jpg'),
              child: Image.asset(imagepath),
            ),
            //Name Of The Coffee
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 8.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(coffeName, style: TextStyle(fontSize: 24)),
                  SizedBox(height: 4),
                  Text(
                    'With Almond Milk',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
            //Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$'+ coffeePrice, style: TextStyle(fontWeight: FontWeight.bold),),
                  Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
