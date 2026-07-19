import 'package:e_ramo_task/Componant/ListViewCard.dart';
import 'package:e_ramo_task/Widgets/ArticalsCard.dart';
import 'package:e_ramo_task/Widgets/Banner2.dart';
import 'package:e_ramo_task/Widgets/BannerCard.dart';
import 'package:e_ramo_task/Widgets/CategoriesCard.dart';
import 'package:e_ramo_task/Componant/LabelWidget.dart';
import 'package:e_ramo_task/Widgets/NavBar.dart';
import 'package:e_ramo_task/Widgets/UpCommingCard.dart';
import 'package:flutter/material.dart';

class EramoTask extends StatefulWidget {
  const EramoTask({super.key});

  @override
  State<EramoTask> createState() => _EramoTaskState();
}

class _EramoTaskState extends State<EramoTask> {
  int currentIndex = 0;
  int currentIndex2 = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF00ACC1),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.grey,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Hello...',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                'rasha elsayed',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: SizedBox(
                          child: Image.asset(
                            "assets/Icon.png",
                            width: 40,
                            height: 40,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white),
                        ),
                        child: const Icon(Icons.tune, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Colors.grey,
                            ),
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: 23),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: ListView(
                  children: [
                    BannerCard(currentIndex: currentIndex),
                    Labelwidget(title: "UpcomingCourse"),
                    UpComingCard(),
                    Labelwidget(title: "Top Categories"),
                    CategoriesCard(),
                    Labelwidget(title: "Featured Courses"),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) => ListViewCard(
                          title: "Digital Art",
                          subTitle: "Graphic Design",
                          price: "250",
                          duration: "10 days",
                          hasPrice: true,
                          isFavorite: true,
                          image: "assets/Digital.png",
                          hasAcademy: true,
                          hasDuration: true,
                          academy: "Galilion Academy",
                        ),
                      ),
                    ),
                    Banner2(),
                    Labelwidget(title: "Music Courses"),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) => ListViewCard(
                          title: "Name of Course",
                          subTitle: "Text will put in this place",
                          hasPrice: true,
                          image: "assets/Music.png",
                          price: "250 QAR",
                        ),
                      ),
                    ),
                    Labelwidget(title: "Art Courses"),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) => ListViewCard(
                          title: "Name of Course",
                          subTitle: "Text will put in this place",
                          hasPrice: true,
                          price: "250 QAR",
                          image: "assets/Art.png",
                        ),
                      ),
                    ),
                    Labelwidget(title: "Discount For this Month"),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) => ListViewCard(
                          title: "Name of Course",
                          subTitle: "Text will put in this place",
                          hasPrice: true,
                          hasdiscount: true,
                          image: "assets/Discount.png",
                          price: "250 QAR",
                          discount: "10% off",
                        ),
                      ),
                    ),
                    Labelwidget(title: "Game Courses"),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        itemBuilder: (context, index) => ListViewCard(
                          title: "Name of  Course",
                          subTitle: "Text will put in this place",
                          hasPrice: true,
                          image: "assets/Games.png",
                          price: "250 QAR",
                        ),
                      ),
                    ),
                    Labelwidget(title: "Articals"),
                    Articalscard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex2: currentIndex2,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
