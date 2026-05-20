import 'package:flutter/material.dart';
import '../models/wisata.dart';
import '../services/ticket_service.dart';
import 'my_tickets_page.dart';

class DetailPage extends StatelessWidget {
  final Wisata wisata;

  const DetailPage({super.key, required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [

          // ================= IMAGE =================
          SizedBox(
            height: 300,
            width: double.infinity,
            child: Image.network(
              wisata.gambar,
              fit: BoxFit.cover,
            ),
          ),

          // ================= BACK BUTTON =================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),

          // ================= CONTENT =================
          DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.6,
            maxChildSize: 0.95,
            builder: (_, controller) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F6FA),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: controller,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // DRAG INDICATOR
                      Center(
                        child: Container(
                          width: 50,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ================= TITLE =================
                      Text(
                        wisata.nama,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // ================= LOCATION =================
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.green),
                          const SizedBox(width: 5),
                          Text(
                            wisata.lokasi,
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // ================= RATING =================
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange),
                          const SizedBox(width: 5),
                          Text(
                            wisata.rating.toString(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ================= DESCRIPTION =================
                      const Text(
                        "Deskripsi",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        wisata.deskripsi,
                        style: TextStyle(
                          color: Colors.grey[700],
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // =============== JAM BUKA ===============
                      if (wisata.jamBuka != null) ...[
                        const SizedBox(height: 12),
                        const Text(
                          "Jam Buka",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          wisata.jamBuka!,
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],

                      // =============== FASILITAS ===============
                      if (wisata.fasilitas != null && wisata.fasilitas!.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        const Text(
                          "Fasilitas",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: wisata.fasilitas!
                              .map((f) => Chip(label: Text(f)))
                              .toList(),
                        ),
                      ],

                      // =============== TIPS ===============
                      if (wisata.tips != null) ...[
                        const SizedBox(height: 12),
                        const Text(
                          "Tips",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          wisata.tips!,
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],

                      // =============== SUMBER ===============
                      if (wisata.sumber != null) ...[
                        const SizedBox(height: 12),
                        const Text(
                          "Sumber",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          wisata.sumber!,
                          style: TextStyle(color: Colors.blueGrey[700], fontSize: 12),
                        ),
                      ],

                      const SizedBox(height: 18),

                      // ================= BUTTON =================
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F6E4F),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            _showBookingConfirmation(context);
                          },
                          child: const Text(
                            "Pesan Tiket Sekarang",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }

  void _showBookingConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Konfirmasi Pesanan"),
        content: Text("Apakah kamu yakin ingin memesan tiket ke ${wisata.nama}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F6E4F),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () async {
              await TicketService.addTicket(wisata.nama);
              if (context.mounted) {
                Navigator.pop(context); // Close confirm dialog
                _showSuccessDialog(context);
              }
            },
            child: const Text("Ya, Pesan", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 60),
            const SizedBox(height: 16),
            const Text(
              "Tiket Berhasil Dipesan!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text("Tiket ${wisata.nama} sudah tersedia di menu Ticket Saya.", textAlign: TextAlign.center),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F6E4F),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.pop(context); // Close success dialog
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MyTicketsPage()),
                  );
                },
                child: const Text("Lihat Tiket Saya", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }
}