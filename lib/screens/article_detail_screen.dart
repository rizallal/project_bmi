import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Map<String, String> article;

  const ArticleDetailScreen({
    super.key,
    required this.article,
  });

  String _getImageUrl(String title) {
    if (title.contains('Berat Badan')) {
      return 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800&q=80';
    } else if (title.contains('Olahraga')) {
      return 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=800&q=80';
    } else if (title.contains('Pola Makan')) {
      return 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80';
    }
    return 'https://images.unsplash.com/photo-1505576399279-565b52d4ac71?w=800&q=80';
  }

  IconData _getArticleIcon(String title) {
    if (title.contains('Berat Badan')) {
      return Icons.monitor_weight;
    } else if (title.contains('Olahraga')) {
      return Icons.fitness_center;
    } else if (title.contains('Pola Makan')) {
      return Icons.restaurant_menu;
    }
    return Icons.health_and_safety;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF005DB4),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Detail Artikel",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Container with Real Photo
                    Container(
                      width: double.infinity,
                      height: 240,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Network Image
                            Image.network(
                              _getImageUrl(article['title']!),
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  color: const Color(0xFF005688).withOpacity(0.1),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      value: loadingProgress.expectedTotalBytes != null
                                          ? loadingProgress.cumulativeBytesLoaded /
                                              loadingProgress.expectedTotalBytes!
                                          : null,
                                      color: const Color(0xFF005DB4),
                                    ),
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: const Color(0xFF005688).withOpacity(0.1),
                                  child: Icon(
                                    _getArticleIcon(article['title']!),
                                    size: 80,
                                    color: const Color(0xFF005688),
                                  ),
                                );
                              },
                            ),
                            // Gradient Overlay
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.3),
                                  ],
                                ),
                              ),
                            ),
                            // Icon Badge
                            Positioned(
                              top: 16,
                              right: 16,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.9),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _getArticleIcon(article['title']!),
                                  size: 28,
                                  color: const Color(0xFF005688),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Date
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF005DB4).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: Color(0xFF005688),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            article['date']!,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: const Color(0xFF005688),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Title
                    Text(
                      article['title']!,
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF005688),
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Description
                    Text(
                      article['description']!,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[700],
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Full Content
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF005DB4).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.article,
                                  size: 20,
                                  color: Color(0xFF005688),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Konten Lengkap",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF005688),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _getFullContent(article['title']!),
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              color: Colors.grey[700],
                              height: 1.7,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Tips Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF005DB4), Color(0xFF0059A1)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.lightbulb,
                            color: Colors.white,
                            size: 32,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              "Konsultasikan dengan profesional kesehatan untuk program yang sesuai dengan kondisi Anda.",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.white,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getFullContent(String title) {
    if (title.contains('Berat Badan')) {
      return '''
1. Makan dengan Porsi yang Tepat
Mengatur porsi makan adalah kunci utama. Gunakan piring yang lebih kecil untuk membantu mengontrol porsi. Makan perlahan dan nikmati setiap suapan.

2. Perbanyak Konsumsi Protein dan Serat
Protein membantu membangun otot dan membuat kenyang lebih lama. Serat dari sayuran dan buah membantu pencernaan dan menjaga berat badan tetap stabil.

3. Minum Air Putih yang Cukup
Minimal 8 gelas sehari. Air membantu metabolisme tubuh dan mengurangi rasa lapar palsu. Minum air sebelum makan dapat membantu mengurangi porsi makan.

4. Tidur yang Cukup
Kurang tidur dapat meningkatkan hormon lapar dan menurunkan hormon kenyang. Usahakan tidur 7-8 jam setiap malam.

5. Kelola Stress dengan Baik
Stress dapat memicu makan berlebihan. Lakukan aktivitas yang menenangkan seperti yoga, meditasi, atau hobi yang disukai.
''';
    } else if (title.contains('Olahraga')) {
      return '''
Manfaat Olahraga Rutin:

• Meningkatkan Kesehatan Jantung
Olahraga aerobik seperti jogging, berenang, atau bersepeda dapat memperkuat jantung dan meningkatkan sirkulasi darah.

• Mengontrol Berat Badan
Aktivitas fisik membakar kalori dan meningkatkan metabolisme. Kombinasi kardio dan latihan kekuatan sangat efektif.

• Meningkatkan Mood dan Energi
Olahraga melepaskan endorfin yang membuat perasaan lebih bahagia dan mengurangi stress.

• Meningkatkan Kualitas Tidur
Olahraga teratur membantu tidur lebih nyenyak, namun hindari olahraga intensif menjelang waktu tidur.

Tips Memulai:
- Mulai dengan 15-20 menit per hari
- Pilih aktivitas yang Anda sukai
- Tingkatkan intensitas secara bertahap
- Konsisten adalah kuncinya
''';
    } else {
      return '''
Prinsip Pola Makan Sehat:

1. Konsumsi Makanan Beragam
Pastikan piring Anda mengandung karbohidrat kompleks, protein, lemak sehat, vitamin dan mineral dari berbagai sumber makanan.

2. Perbanyak Sayur dan Buah
Minimal 5 porsi per hari. Sayur dan buah kaya akan vitamin, mineral, dan antioksidan yang penting untuk tubuh.

3. Batasi Gula dan Garam
Terlalu banyak gula dapat menyebabkan diabetes dan obesitas. Garam berlebih dapat meningkatkan tekanan darah.

4. Pilih Lemak Sehat
Konsumsi lemak dari ikan, kacang-kacangan, alpukat, dan minyak zaitun. Hindari lemak trans dan lemak jenuh berlebih.

5. Makan Teratur
Jangan skip makan, terutama sarapan. Makan teratur membantu menjaga metabolisme dan mencegah makan berlebihan.

6. Perhatikan Cara Memasak
Pilih metode memasak yang sehat seperti mengukus, merebus, atau memanggang. Kurangi gorengan.
''';
    }
  }
}