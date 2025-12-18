import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExerciseScreen extends StatefulWidget {
  final String category;
  final double bmi;

  const ExerciseScreen({
    super.key,
    required this.category,
    required this.bmi,
  });

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  List<Map<String, dynamic>> getExercises() {
    if (widget.category == "Kekurangan Berat Badan") {
      return [
        {
          'name': 'Push-ups',
          'duration': '3 set x 10 repetisi',
          'calories': '30 kalori',
          'icon': Icons.fitness_center,
          'description': 'Membangun massa otot dada dan lengan',
        },
        {
          'name': 'Squats',
          'duration': '3 set x 15 repetisi',
          'calories': '40 kalori',
          'icon': Icons.airline_seat_legroom_normal,
          'description': 'Melatih otot kaki dan bokong',
        },
        {
          'name': 'Pull-ups',
          'duration': '3 set x 8 repetisi',
          'calories': '35 kalori',
          'icon': Icons.accessibility_new,
          'description': 'Melatih otot punggung dan lengan',
        },
        {
          'name': 'Plank',
          'duration': '3 set x 30 detik',
          'calories': '25 kalori',
          'icon': Icons.self_improvement,
          'description': 'Memperkuat otot core',
        },
      ];
    } else if (widget.category == "Kelebihan Berat Badan" || 
               widget.category == "Obesitas") {
      return [
        {
          'name': 'Jalan Cepat',
          'duration': '30 menit',
          'calories': '150 kalori',
          'icon': Icons.directions_walk,
          'description': 'Kardio ringan untuk pemula',
        },
        {
          'name': 'Jogging',
          'duration': '20 menit',
          'calories': '200 kalori',
          'icon': Icons.directions_run,
          'description': 'Membakar lemak dengan efektif',
        },
        {
          'name': 'Bersepeda',
          'duration': '30 menit',
          'calories': '250 kalori',
          'icon': Icons.directions_bike,
          'description': 'Kardio yang ramah sendi',
        },
        {
          'name': 'Berenang',
          'duration': '30 menit',
          'calories': '300 kalori',
          'icon': Icons.pool,
          'description': 'Latihan seluruh tubuh',
        },
        {
          'name': 'Jump Rope',
          'duration': '15 menit',
          'calories': '180 kalori',
          'icon': Icons.sports_gymnastics,
          'description': 'Membakar kalori dengan cepat',
        },
        {
          'name': 'Zumba/Aerobik',
          'duration': '30 menit',
          'calories': '220 kalori',
          'icon': Icons.music_note,
          'description': 'Olahraga yang menyenangkan',
        },
      ];
    }
    return [];
  }

  Map<String, String> getNutritionTips() {
    if (widget.category == "Kekurangan Berat Badan") {
      return {
        'title': 'Tips Nutrisi untuk Menambah Berat Badan',
        'tips': '''
• Makan lebih sering (5-6 kali sehari)
• Tambahkan cemilan sehat berkalori tinggi
• Konsumsi protein tinggi (daging, telur, kacang)
• Minum smoothie dan jus buah
• Tambahkan topping kaya kalori (selai kacang, keju)
• Makan porsi besar makanan favorit
• Suplemen protein jika perlu
'''
      };
    } else {
      return {
        'title': 'Tips Nutrisi untuk Menurunkan Berat Badan',
        'tips': '''
• Kurangi porsi makan secara bertahap
• Hindari makanan tinggi gula dan lemak jenuh
• Perbanyak sayur dan buah
• Minum air putih sebelum makan
• Hindari makan larut malam
• Pilih karbohidrat kompleks (nasi merah, oat)
• Batasi minuman manis dan bersoda
• Konsumsi protein tanpa lemak
'''
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final exercises = getExercises();
    final nutritionTips = getNutritionTips();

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
                      "Program Latihan",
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
                    // Info Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Icon(
                            widget.category == "Kekurangan Berat Badan"
                                ? Icons.trending_up
                                : Icons.trending_down,
                            size: 48,
                            color: const Color(0xFF005DB4),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.category == "Kekurangan Berat Badan"
                                ? "Program Penambahan Berat Badan"
                                : "Program Penurunan Berat Badan",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005688),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "BMI Anda: ${widget.bmi.toStringAsFixed(1)}",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Exercise List Title
                    Row(
                      children: [
                        const Icon(
                          Icons.fitness_center,
                          color: Color(0xFF005688),
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Latihan yang Direkomendasikan",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005688),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Exercise List
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: exercises.length,
                      itemBuilder: (context, index) {
                        final exercise = exercises[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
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
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF005DB4).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  exercise['icon'],
                                  color: const Color(0xFF005DB4),
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      exercise['name'],
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF005688),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      exercise['description'],
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.timer_outlined,
                                          size: 16,
                                          color: Colors.grey[500],
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          exercise['duration'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Icon(
                                          Icons.local_fire_department,
                                          size: 16,
                                          color: Colors.orange[400],
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          exercise['calories'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 32),

                    // Nutrition Tips
                    Row(
                      children: [
                        const Icon(
                          Icons.restaurant_menu,
                          color: Color(0xFF005688),
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            nutritionTips['title']!,
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005688),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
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
                      child: Text(
                        nutritionTips['tips']!,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[700],
                          height: 1.8,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Motivational Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF005DB4), Color(0xFF0059A1)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.emoji_events,
                            color: Colors.white,
                            size: 40,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Konsistensi adalah Kunci!",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Lakukan latihan ini secara rutin dan kombinasikan dengan pola makan sehat untuk hasil maksimal.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.5,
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
}