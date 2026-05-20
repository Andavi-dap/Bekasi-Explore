import 'package:flutter/material.dart';
import '../models/wisata.dart';
import '../data/wisata_data.dart';
import 'detail_page.dart';
import 'quiz_page.dart';
import 'main_page.dart';
import 'category_page.dart';
import 'all_destinations_page.dart';
import '../services/favorite_service.dart';
import 'my_tickets_page.dart';
import 'favorites_page.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Wisata> filteredList = wisataList;

  Set<String> favorites = {};
  String selectedCategory = "Nature";
  String? hoveredCategory;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() async {
    final data = await FavoriteService.getFavorites();
    setState(() {
      favorites = data.toSet();
    });
  }

  void toggleFavorite(String name) async {
    if (favorites.contains(name)) {
      await FavoriteService.removeFavorite(name);
    } else {
      await FavoriteService.addFavorite(name);
    }

    loadFavorites();
  }

  void search(String query) {
    final results = wisataList.where((w) {
      final name = w.nama.toLowerCase();
      final location = w.lokasi.toLowerCase();
      final input = query.toLowerCase();

      return name.contains(input) || location.contains(input);
    }).toList();

    setState(() {
      filteredList = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // ================= DRAWER =================
      drawer: const AppDrawer(),

      // ================= FLOAT BUTTON =================
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0F6E4F),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FavoritesPage()),
          );
          loadFavorites();
        },
        child: const Icon(Icons.favorite_border), // bukan filled
      ),

      // ================= BODY =================
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= HEADER =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu, color: Color(0xFF0F6E4F)),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  ),
                  const Text(
                    "Bekasi Explore",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F6E4F),
                    ),
                  ),
                  const CircleAvatar(radius: 16, backgroundColor: Colors.black),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Explore Bekasi!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                "Bekasi kite KEREN, nyok kite Explore",
                style: TextStyle(color: Colors.grey[600]),
              ),

              const SizedBox(height: 20),

              // ================= SEARCH =================
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        onChanged: search,
                        decoration: const InputDecoration(
                          icon: Icon(Icons.search),
                          hintText: "Mau kemana nih kite?",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // FILTER BUTTON
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text("Filter coming soon 🔥"),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ================= CATEGORY =================
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    categoryChip(context, "Alam"),
                    categoryChip(context, "Kuliner"),
                    categoryChip(context, "Budaya"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= FEATURED =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Destinasi Rekomendasi",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AllDestinationsPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Lihat Semua",
                      style: TextStyle(color: Color(0xFF0F6E4F)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final Wisata w = filteredList[index];
                    return destinationCard(context, w);
                  },
                ),
              ),

              const SizedBox(height: 20),

              // ================= QUIZ =================
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6DD5A3), Color(0xFF4CAF82)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Quiz of Bekasi",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Seberapa Bekasi Lo?",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F6E4F),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const QuizPage()),
                        );
                      },
                      child: const Text("Mulai"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= MENU =================
              Row(
                children: [
                  Expanded(
                    child: menuCard(
                      context,
                      "Maps",
                      Icons.map,
                      Colors.orange.shade200,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: menuCard(
                      context,
                      "Ticket Saya",
                      Icons.confirmation_number,
                      Colors.blue.shade200,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= CATEGORY =================
  Widget categoryChip(BuildContext context, String text) {
    final isActive = selectedCategory == text;
    final isHover = hoveredCategory == text;

    return MouseRegion(
      onEnter: (_) {
        setState(() {
          hoveredCategory = text;
        });
      },
      onExit: (_) {
        setState(() {
          hoveredCategory = null;
        });
      },
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = text;
          });

          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CategoryPage(category: text)),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF0F6E4F)
                : isHover
                    ? const Color.fromRGBO(15, 110, 79, 0.7)
                    : Colors.grey[200],
            borderRadius: BorderRadius.circular(20),
          ),

          // 🔥 SCALE EFFECT
          transform: Matrix4.diagonal3Values(isHover ? 1.05 : 1.0, isHover ? 1.05 : 1.0, 1.0),
          child: Text(
            text,
            style: TextStyle(
              color: isActive || isHover ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // ================= DESTINATION =================
  Widget destinationCard(BuildContext context, dynamic wisata) {
    final isFav = favorites.contains(wisata.nama);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailPage(wisata: wisata)),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE + FAVORITE BUTTON
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    wisata.gambar,
                    height: 130,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        height: 130,
                        color: Colors.grey[200],
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/images/quiz_placeholder.png',
                      height: 130,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () => toggleFavorite(wisata.nama),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    wisata.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "📍 ${wisata.lokasi}",
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= MENU =================
  Widget menuCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        if (title == "Maps") {
          MainPageState.of(context)?.changeTab(1);
        } else if (title == "Ticket Saya") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MyTicketsPage()),
          );
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(title)));
        }
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
