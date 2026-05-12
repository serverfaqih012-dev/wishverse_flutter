import 'package:flutter/material.dart';
import 'detail.screen.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

@override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  late final List<Widget> screens = [
    buildHomeContent(),
    AddScreen(),
  ];

  final List<Map<String, String>> wishlist = [
     
 {
    "title": "One Piece",
    "type": "Anime",
    "rating": "9.5",
    "image": "assets/images/onepiece.jpg",
    "banner": "assets/images/opbanner.jpg",
    "description": "One Piece tells the adventure of Luffy and his pirate crew searching for the legendary treasure called One Piece.",
  },
  {
    "title": "Genshin Impact",
    "type": "Game",
    "rating": "9.0",
    "image": "assets/images/genshin.jpg",
    "banner": "assets/images/genshinbanner.jpg",
    "description": "Genshin Impact is an open-world RPG game with elemental combat and beautiful fantasy exploration.",
  },
  {
    "title": "Solo Leveling",
    "type": "Anime",
    "rating": "9.2",
    "image":"assets/images/solo.jpg",
    "banner": "assets/images/solobanner.jpg",
    "description": "Solo Leveling follows Sung Jin-Woo, a weak hunter who becomes the strongest through a mysterious system.",
  },
    {
      "title": "Valorant",
      "type": "Game",
      "rating": "8.8",
      "image": "assets/images/valo.jpg",
      "banner": "assets/images/valobanner.jpg",
      "description": "Valorant is a tactical FPS game combining precise shooting mechanics with unique agent abilities.",
    },
    
  ];

  List<Map<String, String>> get animeList =>
      wishlist.where((item) =>
          item["type"] == "Anime").toList();

  List<Map<String, String>> get gameList =>
      wishlist.where((item) =>
          item["type"] == "Game").toList();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,

      child: Scaffold(
        backgroundColor: Colors.grey[100],

        appBar: AppBar(
          backgroundColor: Colors.deepPurple,

          title: const Text(
            "Anime Game Wishlist",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),

        body: screens[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          selectedItemColor: Colors.deepPurple,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.add
              ),
              label: "Add",
            ),
          ],
         ),
        ),
       );
    }

    Widget buildHomeContent() {
      return DefaultTabController(
        length: 7, 
        child: Column(
          children: [
            Container(
              color: Colors.deepPurple,
              child: TabBar(
                labelColor: const Color.fromARGB(179, 255, 255, 255),
                unselectedLabelColor: const Color.fromARGB(255, 0, 0, 0),
                indicator: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(12),
                ),
                tabs: [
                  Tab(text: "All"),
                  Tab(text: "Anime"),
                  Tab(text: "Game"),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  buildWishlist(wishlist),
                  buildWishlist(animeList),
                  buildWishlist(gameList),
                ],
              ),
            ),
          ],
        ),
      );
    }

      Widget buildWishlist(
        List<Map<String, String>> data) {
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data [index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>
                    DetailScreen(item: item),
                    ),
                  );
                },
                  child: Container(
                    margin: EdgeInsets.all(12),
                    child: Card(
                      elevation: 7,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.deepPurple[100],
                              ),
                              child: ClipRRect(
                                borderRadius: 
                                BorderRadius.circular(5),
                                child: Image.asset(
                                  item["image"]!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["title"]!,
                                    style: TextStyle(
                                      fontSize: 20, fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.deepPurple,
                                          borderRadius: BorderRadius.circular(20)
                                        ),
                                        child: Text(
                                          item["type"]!,
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 20,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        item["rating"]!,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              );
            }
          );
        }
}