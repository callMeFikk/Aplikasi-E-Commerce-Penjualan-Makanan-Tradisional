import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'main_tab.dart'; // ✅ pastikan file ini ada di folder screens/

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;

    // Skala responsif
    double textScale = width / 390;
    double padScale = width / 400;

    return Scaffold(
      backgroundColor: const Color(0xFF89CFF0),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF89CFF0), Color(0xFF6BB7C8)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20 * padScale),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                FadeInDown(
                  duration: const Duration(milliseconds: 700),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 28 * padScale,
                            backgroundImage: const AssetImage(
                              'assets/images/ava.jpg',
                            ),
                          ),
                          SizedBox(width: 10 * padScale),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Hello,",
                                style: TextStyle(
                                  fontSize: 14 * textScale,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                "Emily Ava",
                                style: TextStyle(
                                  fontSize: 18 * textScale,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.notifications_none,
                          size: 28 * padScale,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25 * padScale),

                // TITLE
                FadeInLeft(
                  duration: const Duration(milliseconds: 700),
                  child: Text(
                    "Explore Delicious Recipes",
                    style: TextStyle(
                      fontSize: 26 * textScale,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                SizedBox(height: 15 * padScale),

                // SEARCH BAR
                FadeInRight(
                  duration: const Duration(milliseconds: 700),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(25 * padScale),
                    ),
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search recipes...",
                        hintStyle: const TextStyle(color: Colors.white70),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.white70,
                          size: 22 * padScale,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20 * padScale,
                          vertical: 14 * padScale,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20 * padScale),

                // CATEGORY CHIPS
                FadeInUp(
                  duration: const Duration(milliseconds: 700),
                  child: SizedBox(
                    height: 95 * padScale,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategory("Salad", "🥗", textScale, padScale),
                        _buildCategory("Pizza", "🍕", textScale, padScale),
                        _buildCategory("Burger", "🍔", textScale, padScale),
                        _buildCategory("Steak", "🥩", textScale, padScale),
                        _buildCategory("Seafood", "🦞", textScale, padScale),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 25 * padScale),

                // RECIPE CARDS
                FadeInUp(
                  duration: const Duration(milliseconds: 700),
                  child: _buildRecipeCard(
                    title: "Aegean Breeze Salad",
                    time: "20 minutes",
                    image: "assets/images/hero1.jpg",
                    color: const Color(0xFFB3E5FC),
                    context: context,
                    textScale: textScale,
                    padScale: padScale,
                    width: width,
                  ),
                ),
                SizedBox(height: 20 * padScale),
                FadeInUp(
                  duration: const Duration(milliseconds: 900),
                  child: _buildRecipeCard(
                    title: "Spicy Chicken Burger",
                    time: "30 minutes",
                    image: "assets/images/hero2.jpg",
                    color: const Color(0xFFB2EBF2),
                    context: context,
                    textScale: textScale,
                    padScale: padScale,
                    width: width,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const MainTab(), // ✅ TAB ADA DI SINI
    );
  }

  /// Widget kategori
  Widget _buildCategory(
    String title,
    String emoji,
    double textScale,
    double padScale,
  ) {
    return Container(
      margin: EdgeInsets.only(right: 15 * padScale),
      padding: EdgeInsets.symmetric(
        horizontal: 18 * padScale,
        vertical: 12 * padScale,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(25 * padScale),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: TextStyle(fontSize: 28 * textScale)),
          SizedBox(height: 5 * padScale),
          FittedBox(
            child: Text(
              title,
              style: TextStyle(fontSize: 14 * textScale, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  /// Widget kartu resep
  Widget _buildRecipeCard({
    required String title,
    required String time,
    required String image,
    required Color color,
    required BuildContext context,
    required double textScale,
    required double padScale,
    required double width,
  }) {
    return Container(
      padding: EdgeInsets.all(18 * padScale),
      decoration: BoxDecoration(
        color: color.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20 * padScale),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18 * textScale,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 10 * padScale),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 18 * padScale,
                      color: Colors.black54,
                    ),
                    SizedBox(width: 5 * padScale),
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 13 * textScale,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10 * padScale),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25 * padScale),
                    ),
                    elevation: 2,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20 * padScale,
                      vertical: 8 * padScale,
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "See Recipe",
                    style: TextStyle(fontSize: 13 * textScale),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10 * padScale),
          Flexible(
            flex: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15 * padScale),
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}
