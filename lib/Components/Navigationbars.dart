import 'package:flutter/material.dart';
import 'package:unknown/pages/Shop.dart';
import 'package:unknown/pages/CartPage.dart';
import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/utils/responsive.dart';

class Navigationbars extends StatefulWidget {
  const Navigationbars({super.key});

  @override
  State<Navigationbars> createState() => _NavigationbarsState();
}

class _NavigationbarsState extends State<Navigationbars> {
  int selectedpage = 0;
  final _pages = [Shop(), CartPage()];

  void Navigatorpage(int index) {
    setState(() {
      selectedpage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[selectedpage],
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Image.asset(
            'lib/images/one.png',
            width: Responsive.w(context) * 0.4,
            height: Responsive.h(context) * 0.41,
            color: AppTheme.text,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(
              Icons.menu,
              size: Responsive.icon(context),
            ),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: AppTheme.primary,
        child: Column(
          children: [
            Image.asset(
              'lib/images/one.png',
              width: Responsive.w(context) * 0.4,
              height: Responsive.h(context) * 0.41,
              color: AppTheme.text,
            ),
            ListTile(
              leading: Icon(
                Icons.shopping_cart,
                size: Responsive.icon(context),
              ),
              title: Text(
                "Cart",
                style: AppTextStyle.body,
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.logout,
                size: Responsive.icon(context),
              ),
              title: Text(
                "Logout",
                style: AppTextStyle.body,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedpage,
        selectedItemColor: AppTheme.subtitle2,
        unselectedItemColor: AppTheme.subtitle,
        onTap: Navigatorpage,
        backgroundColor: const Color.fromARGB(255, 221, 188, 147),
        elevation: 0,
        selectedLabelStyle: AppTextStyle.subtitle,
        unselectedLabelStyle: AppTextStyle.subtitle,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_bag,
              color: AppTheme.subtitle,
              size: Responsive.icon(context),
            ),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_cart_rounded,
              color: AppTheme.subtitle,
              size: Responsive.icon(context),
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}