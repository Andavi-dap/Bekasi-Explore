class Wisata {
  final String nama;
  final String lokasi;
  final String deskripsi;
  final String gambar;
  final double rating;
  final String kategori;
  final List<String>? fasilitas;
  final String? jamBuka;
  final String? tips;
  final String? sumber;

  Wisata({
    required this.nama,
    required this.lokasi,
    required this.deskripsi,
    required this.gambar,
    required this.rating,
    required this.kategori,
    this.fasilitas,
    this.jamBuka,
    this.tips,
    this.sumber,
  });
}