import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import 'detail_page.dart';

class CategoryPage extends StatelessWidget {
  final String category;

  const CategoryPage({super.key, required this.category});

  // THEME HELPER
  Map<String, dynamic> _getCategoryTheme() {
    switch (category.toLowerCase()) {
      case 'alam':
        return {
          'color': const Color(0xFF0F6E4F),
          'image': 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&q=80&w=1000',
          'subtitle': 'Nikmati keindahan alam hijau Bekasi.'
        };
      case 'kuliner':
        return {
          'color': const Color(0xFFE67E22),
          'image': 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&q=80&w=1000',
          'subtitle': 'Jelajahi rasa otentik khas Bekasi.'
        };
      case 'budaya':
      case 'sejarah':
        return {
          'color': const Color(0xFF8E44AD),
          'image': 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&q=80&w=1000',
          'subtitle': 'Warisan luhur dan cerita sejarah.'
        };
      default:
        return {
          'color': const Color(0xFF3498DB),
          'image': 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&q=80&w=1000',
          'subtitle': 'Tempat seru untuk dikunjungi.'
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = _getCategoryTheme();
    final filtered = wisataList
        .where((w) => w.kategori.toLowerCase() == category.toLowerCase())
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: CustomScrollView(
        slivers: [
          // THEMATIC HEADER
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            backgroundColor: theme['color'],
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                category,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    theme['image'],
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.2),
                          theme['color'].withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 60,
                    left: 20,
                    child: Text(
                      theme['subtitle'],
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  )
                ],
              ),
            ),
          ),

          // DISCOVERY GRID
          filtered.isEmpty
              ? SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 80, color: Colors.grey[300]),
                        const SizedBox(height: 10),
                        const Text("Belum ada data untuk kategori ini", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                )
              : SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.8,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final w = filtered[index];
                        return _buildModernCategoryCard(context, w, theme['color']);
                      },
                      childCount: filtered.length,
                    ),
                  ),
                ),
                
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  Widget _buildModernCategoryCard(BuildContext context, dynamic w, Color mainColor) {
    bool isRecommended = w.rating >= 4.5;

    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(wisata: w)));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE SECTION
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                      image: DecorationImage(
                        image: NetworkImage(w.gambar),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (isRecommended)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFACC15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text("POPULAR", 
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8, color: Colors.black)),
                      ),
                    ),
                ],
              ),
            ),
            
            // INFO SECTION
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    w.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 12),
                      const SizedBox(width: 4),
                      Text(w.rating.toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Icon(Icons.arrow_forward_ios, color: mainColor, size: 12),
                    ],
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