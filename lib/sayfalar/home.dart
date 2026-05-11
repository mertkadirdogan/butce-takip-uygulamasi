import 'package:bitirme_projesi_2/sayfalar/todo/todo.dart';
import 'package:bitirme_projesi_2/sayfalar/cuzdan/cuzdan.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _pageIndex = 0;
  final List<Widget> _pages = [Yapilacaklar(), Cuzdan()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFBEE9E8),
      body: _pages[_pageIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        color: Color(0XFF5FA8D3),
        buttonBackgroundColor: Color(0XFF5FA8D3),
        height: 60,
        items: <Widget>[
          Image.asset(
            'assets/images/done.png',
            width: 40,
          ),
          Image.asset(
            'assets/images/wallet.png',
            width: 40,
          )
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
    );
  }
}
