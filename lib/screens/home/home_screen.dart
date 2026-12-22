import 'package:flutter/material.dart';
import 'package:l2m2/screens/home/about_tab.dart';
import 'package:l2m2/screens/home/products_tab.dart';
import 'package:l2m2/screens/home/promo_tab.dart';
import 'package:l2m2/screens/register/register_screen.dart';
import 'package:l2m2/screens/register/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Базарчик'),
          actions: [
            IconButton(
              icon: const Icon(Icons.person_2_outlined),
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginScreen (),
                    ),
                  );
              }
            ),
          ],
          bottom: TabBar(
            indicator: BoxDecoration(
              color: Colors.pink.shade100,
              borderRadius: BorderRadius.circular(30),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(icon: Icon(Icons.shopping_basket), text: 'Товары'),
              Tab(icon: Icon(Icons.local_offer), text: 'Акции'),
              Tab(icon: Icon(Icons.info_outline), text: 'О нас'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [ProductsTab(), PromoTab(), AboutTab()],
        ),
      ),
      );
  }
}
