import 'package:flutter/material.dart';
import '../services/favorite_service.dart';
import '../data/wisata_data.dart';
import 'detail_page.dart';
import 'main_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() async {
    final data = await FavoriteService.getFavorites();
    if (mounted) {
      setState(() {
        favorites = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final favWisata = wisataList
        .where((w) => favorites.contains(w.nama))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: CustomScrollView(
        slivers: [
          // THEMATIC HEADER
          SliverAppBar(
            expandedHeight: 180.0,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFFE74C3C),
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Wishlist Petualangan", 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE74C3C), Color(0xFFF08080)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Icon(Icons.favorite, size: 80, color: Colors.white.withOpacity(0.2)),
                ),
              ),
            ),
          ),

          // STATS & COUNT
          if (favWisata.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    const Icon(Icons.bookmark, color: Colors.grey, size: 16),
                    const SizedBox(width: 8),
                    Text(
                      "Kamu menyimpan ${favWisata.length} destinasi favorit",
                      style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),

          // LIST OF FAVORITES
          favWisata.isEmpty
              ? SliverFillRemaining(
                  child: _buildEmptyState(),
                )
              : SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final w = favWisata[index];
                        return _buildWishlistCard(context, w);
                      },
                      childCount: favWisata.length,
                    ),
                  ),
                ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.favorite_border_rounded, size: 100, color: Colors.red[200]),
          ),
          const SizedBox(height: 25),
          const Text(
            "Wishlist Kosong",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "Belum ada tempat yang kamu simpan.\nYuk, jelajahi Bekasi sekarang!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F6E4F),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            onPressed: () {
              MainPageState.of(context)?.changeTab(0); // Go to Home
            },
            child: const Text("Mulai Jelajahi"),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistCard(BuildContext context, dynamic w) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(wisata: w))).then((_) => loadFavorites());
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5)),
          ],
        ),
        child: Row(
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(25), bottomLeft: Radius.circular(25)),
              child: Image.network(
                w.gambar,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(width: 100, height: 100, color: Colors.grey[200], child: const Icon(Icons.broken_image)),
              ),
            ),
            
            // INFO
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      w.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 14),
                        const SizedBox(width: 4),
                        Text(w.rating.toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 10),
                        const Icon(Icons.circle, size: 4, color: Colors.grey),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            w.kategori,
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // UNFAVORITE BUTTON
            IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () async {
                await FavoriteService.removeFavorite(w.nama);
                loadFavorites();
              },
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}