import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  String? selectedGender;
  bool _isLoading = false;
  final AuthService _authService = AuthService();

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.poppins()),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.red,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccess(String message, {bool isNewUser = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isNewUser ? Icons.person_add : Icons.login,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    message,
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            if (isNewUser) ...[
              const SizedBox(height: 4),
              Text(
                'Akun baru berhasil dibuat!',
                style: GoogleFonts.poppins(fontSize: 12),
              ),
            ] else ...[
              const SizedBox(height: 4),
              Text(
                'Riwayat BMI Anda akan ditampilkan',
                style: GoogleFonts.poppins(fontSize: 12),
              ),
            ],
          ],
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _handleLogin() async {
    // Validasi Nama
    if (_nameController.text.trim().isEmpty) {
      _showError('Nama tidak boleh kosong');
      return;
    }

    // Validasi Umur
    if (_ageController.text.trim().isEmpty) {
      _showError('Umur tidak boleh kosong');
      return;
    }

    final age = int.tryParse(_ageController.text.trim());
    if (age == null || age <= 0 || age > 150) {
      _showError('Umur tidak valid (1-150 tahun)');
      return;
    }

    // Validasi Jenis Kelamin
    if (selectedGender == null || selectedGender!.isEmpty) {
      _showError('Pilih jenis kelamin terlebih dahulu');
      return;
    }

    // Show loading
    setState(() => _isLoading = true);

    try {
      print('🔵 Starting login process...');
      
      // Login atau Register otomatis
      final result = await _authService.loginUser(
        name: _nameController.text.trim(),
        age: _ageController.text.trim(),
        gender: selectedGender!,
      );

      setState(() => _isLoading = false);

      if (result['success'] == true) {
        final isNewUser = result['isNewUser'] ?? false;
        
        if (isNewUser) {
          _showSuccess('Selamat datang, ${result['name']}!', isNewUser: true);
        } else {
          _showSuccess('Selamat datang kembali, ${result['name']}!', isNewUser: false);
        }
        
        if (!mounted) return;
        
        // Wait a bit for the success message to show
        await Future.delayed(const Duration(milliseconds: 800));
        
        if (!mounted) return;
        
        // Navigate to HomeScreen
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => 
              const HomeScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOutCubic;
              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              var offsetAnimation = animation.drive(tween);
              return SlideTransition(position: offsetAnimation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        );
      } else {
        _showError(result['message'] ?? 'Gagal login. Silakan coba lagi.');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      _showError('Terjadi kesalahan: ${e.toString()}');
      print('❌ Login Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                
                // Header dengan icon
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF005688).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      size: 64,
                      color: Color(0xFF005688),
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Title
                Text(
                  "HealthMate",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF005688),
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Pengukur & Pemantau BMI Anda",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.black45,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Info text
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Masukkan data diri Anda:",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.blue[700],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.fiber_manual_record, size: 6, color: Colors.blue[600]),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Jika data sudah terdaftar, Anda akan masuk ke profil lama dengan semua riwayat BMI",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.blue[600],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.fiber_manual_record, size: 6, color: Colors.blue[600]),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Jika data belum ada, sistem akan membuat akun baru untuk Anda",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.blue[600],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),

                // Form Fields
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(
                      controller: _nameController,
                      label: "Nama Lengkap",
                      icon: Icons.person_outline,
                      enabled: !_isLoading,
                      hint: "Contoh: Budi Santoso",
                    ),
                    
                    const SizedBox(height: 20),

                    _buildTextField(
                      controller: _ageController,
                      label: "Umur",
                      icon: Icons.calendar_today_outlined,
                      keyboardType: TextInputType.number,
                      enabled: !_isLoading,
                      hint: "Contoh: 25",
                    ),
                    
                    const SizedBox(height: 20),

                    // Gender Dropdown
                    Container(
                      decoration: BoxDecoration(
                        color: _isLoading ? Colors.grey[200] : Colors.grey[50],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: "Jenis Kelamin",
                          labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                          prefixIcon: const Icon(
                            Icons.wc_outlined,
                            color: Color(0xFF005688),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                        ),
                        value: selectedGender,
                        hint: Text(
                          "Pilih jenis kelamin",
                          style: GoogleFonts.poppins(color: Colors.grey[400]),
                        ),
                        items: [
                          DropdownMenuItem(
                            value: "Laki-laki",
                            child: Text("Laki-laki", style: GoogleFonts.poppins()),
                          ),
                          DropdownMenuItem(
                            value: "Perempuan",
                            child: Text("Perempuan", style: GoogleFonts.poppins()),
                          ),
                        ],
                        onChanged: _isLoading ? null : (value) {
                          setState(() {
                            selectedGender = value;
                          });
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 40),

                    // Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0061A1),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          disabledBackgroundColor: Colors.grey[400],
                        ),
                        child: _isLoading
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    "Memeriksa data...",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                "Masuk / Daftar",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool enabled = true,
    String? hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: enabled ? Colors.grey[50] : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        enabled: enabled,
        style: GoogleFonts.poppins(fontSize: 16),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 14),
          labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
          prefixIcon: Icon(
            icon,
            color: const Color(0xFF005688),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }
}