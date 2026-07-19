import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.currentIndex2,
    required this.onTap,
  });

  final int currentIndex2;
  final Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 70,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 15,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Iconcard(icon: Icons.favorite_border, index: 0),
                  Iconcard(icon: Icons.calendar_month_outlined, index: 1),
                  Iconcard(icon: Icons.add_alert_sharp, index: 3),
                  Iconcard(icon: Icons.shopping_cart_outlined, index: 4),
                ],
              ),
            ),
          ),
          Positioned(
            top: -40,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(.9),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.cyan.withOpacity(.35),
                      blurRadius: 25,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: Color(0xff17B6C8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.home_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget Iconcard({required IconData icon, required int index}) {
    return IconButton(
      onPressed: () => onTap(index),
      icon: Icon(
        icon,
        size: 30,
        color: currentIndex2 == index ? const Color(0xff17B6C8) : Colors.grey,
      ),
    );
  }
}
