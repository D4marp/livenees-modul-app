import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              // Branding / Icon
              Center(
                child: Icon(
                  Icons.face_unlock_outlined,
                  size: 96,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Autentikasi Wajah',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Gunakan fitur verifikasi biometrik liveness untuk memvalidasi keaslian pengguna.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                  height: 1.5,
                ),
              ),
              const Spacer(),
              // Step-by-step guides card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.grey[850]!),
                ),
                child: Column(
                  children: [
                    _buildStepRow(
                      context,
                      icon: Icons.camera_front,
                      title: 'Posisikan Wajah',
                      subtitle: 'Pastikan pencahayaan cukup dan wajah tegak.',
                    ),
                    const Divider(
                        height: 24, color: Colors.grey, thickness: 0.1),
                    _buildStepRow(
                      context,
                      icon: Icons.motion_photos_on,
                      title: 'Ikuti Tantangan',
                      subtitle: 'Lakukan gerakan mata, mulut, atau kepala.',
                    ),
                    const Divider(
                        height: 24, color: Colors.grey, thickness: 0.1),
                    _buildStepRow(
                      context,
                      icon: Icons.check_circle_outline,
                      title: 'Verifikasi Berhasil',
                      subtitle: 'Sistem mencocokkan profil wajah terdaftar.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Action trigger button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/webview');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: const Color(0xFF090A0F),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'Mulai Verifikasi Wajah',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
