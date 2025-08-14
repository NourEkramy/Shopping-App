import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> products = [
    {'title': 'Product 1', 'image': 'package_10927184.png'},
    {'title': 'Product 2', 'image': 'package_10927184.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFDCD2D2),
      appBar: AppBar(
        title: Text('Our Products', style: TextStyle(fontFamily: 'Alegreya')),
        centerTitle: true,
        backgroundColor: Color(0xFFD84F56),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  color: Color(0x5CDCD2D2),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/package_10927184.png',
                        height: 100,
                      ),
                      SizedBox(height: 15),
                      Text(product['title']!),
                      IconButton(
                        icon: Icon(Icons.add_shopping_cart),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Item added to the cart')),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 18),
            Text(
              'Hot Offers',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Alegreya',
              ),
            ),
            SizedBox(height: 8),
            Container(
              height: double.maxFinite,
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      ListTile(
                        leading: Image.asset(
                          "assets/images/discount-badge_18744244.png",
                        ),
                        title: Text(
                          'Offer description ${index + 1}',
                          style: TextStyle(fontFamily: 'Inder'),
                        ),
                      ),
                      SizedBox(height: 20),
                      // Add vertical spacing between items
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
