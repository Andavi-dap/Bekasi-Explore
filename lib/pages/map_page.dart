import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/wisata_data.dart';
import 'detail_page.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final List<Map<String, dynamic>> mapData = [
    {
      "nama": "Curug Parigi",
      "kategori": "Alam",
      "latlng": "-6.342459909309315, 106.97039868186253",
      "image": "https://travelspromo.com/wp-content/uploads/2019/09/Curug-Parigi-Bekasi-Om-Cayip-1536x960.jpg",
      "rating": 4.6,
    },
    {
      "nama": "Hutan Bambu",
      "kategori": "Alam",
      "latlng": "-6.253228598759262, 106.99548283768246",
      "image": "https://cdn-jpr.jawapos.com/images/8/2024/01/29/dusun-bambu-lembang-7-3543515257.jpg",
      "rating": 4.4,
    },
    {
      "nama": "Danau Marakash",
      "kategori": "Alam",
      "latlng": "-6.182548866559103, 107.01447888159083",
      "image": "https://travelspromo.com/wp-content/uploads/2021/09/Rainbow-Lake-di-malam-hari-tampak-dari-jauh-Rio-Ferdinand.jpg",
      "rating": 4.3,
    },
    {
      "nama": "Go-Wet Waterpark",
      "kategori": "Rekreasi",
      "latlng": "-6.297587519588686, 107.05086352392114",
      "image": "https://s-light.tiket.photos/t/01E25EBZS3W0FY9GTG6C42E1SE/rsfit1440960gsm/events/2024/08/15/692c5f43-4137-4001-be26-4600c9f1c057-1723709850740-20265879e4b2d726880f6fe208232181.jpg",
      "rating": 4.7,
    },
    {
      "nama": "Gedung Juang 45",
      "kategori": "Budaya",
      "latlng": "-6.2598, 107.0543",
      "image": "https://asset.kompas.com/crops/8xhIXB2TkXO5atB15yhE-3YMrIg=/60x0:1140x720/1200x800/data/photo/2019/03/26/4257216728.jpg",
      "rating": 4.8,
    },
    {
      "nama": "Sate Sapi Tambun",
      "kategori": "Kuliner",
      "latlng": "-6.2625, 107.0632",
      "image": "https://assets.unileversolutions.com/v1/127253719.png",
      "rating": 4.9,
    },
  ];

  String selectedCategory = "Semua";

  void openMap(String latlng) async {
    final url = Uri.parse("https://www.google.com/maps/search/?api=1&query=$latlng");
    await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    final filteredData = selectedCategory == "Semua" 
        ? mapData 
        : mapData.where((d) => d['kategori'] == selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO HIGHLIGHT
            _buildHeroSection(),

            const SizedBox(height: 25),

            // CATEGORY BUBBLES
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Cari Berdasarkan Kategori", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),
            _buildCategoryBar(),

            const SizedBox(height: 25),

            // DISCOVERY GRID
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Destinasi $selectedCategory", 
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("${filteredData.length} lokasi found", 
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            
            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.8,
              ),
              itemCount: filteredData.length,
              itemBuilder: (context, index) {
                return _buildDiscoveryGridCard(filteredData[index]);
              },
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    // Pick the first item as Hero for now
    final hero = mapData[0];
    
    return Stack(
      children: [
        Container(
          height: 350,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(hero['image']),
              fit: BoxFit.cover,
            ),
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
          ),
        ),
        // GRADIENT OVERLAY
        Container(
          height: 350,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.2),
                Colors.black.withOpacity(0.7),
              ],
            ),
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
          ),
        ),
        // HERO CONTENT
        Positioned(
          bottom: 40,
          left: 25,
          right: 25,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFACC15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("TOP PICK", 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
              ),
              const SizedBox(height: 10),
              Text(
                hero['nama'],
                style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                "Temukan keajaiban alam tersembunyi di jantung Bekasi.",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F6E4F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () => openMap(hero['latlng']),
                icon: const Icon(Icons.directions_outlined),
                label: const Text("Rute Sekarang"),
              )
            ],
          ),
        ),
        // APP NAME OVERLAY
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.explore, color: Colors.white),
                ),
                const SizedBox(width: 10),
                const Text("Map Discovery", 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryBar() {
    final categories = ["Semua", "Alam", "Kuliner", "Budaya", "Rekreasi"];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: categories.map((cat) {
          final isSelected = selectedCategory == cat;
          return GestureDetector(
            onTap: () => setState(() => selectedCategory = cat),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF0F6E4F) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  if (!isSelected) BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
                ],
              ),
              child: Text(
                cat,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDiscoveryGridCard(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        // Find matching Wisata object from wisataList
        final wisata = wisataList.firstWhere((w) => w.nama == item['nama']);
        Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(wisata: wisata)));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          image: DecorationImage(
            image: NetworkImage(item['image']),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            // GRADIENT OVERLAY
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                ),
              ),
            ),
            // RATING BADGE
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFACC15), size: 12),
                    const SizedBox(width: 4),
                    Text(item['rating'].toString(), 
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            // NAVIGATION BUTTON
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () => openMap(item['latlng']),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Color(0xFF0F6E4F),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.near_me, color: Colors.white, size: 16),
                ),
              ),
            ),
            // INFO
            Positioned(
              bottom: 15,
              left: 15,
              right: 15,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['nama'],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    item['kategori'],
                    style: const TextStyle(color: Colors.white70, fontSize: 10),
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