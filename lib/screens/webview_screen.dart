import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasPermission = false;
  String _errorMessage = "";

  @override
  void initState() {
    super.initState();
    _checkCameraPermission();
  }

  Future<void> _checkCameraPermission() async {
    try {
      // 1. Request camera permission
      final status = await Permission.camera.request();

      if (status.isGranted) {
        setState(() {
          _hasPermission = true;
        });
        _initializeWebView();
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage =
              "Aplikasi memerlukan akses kamera untuk melakukan perekaman liveness.";
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = "Terjadi kesalahan perizinan: ${e.toString()}";
      });
    }
  }

  void _initializeWebView() {
    // Determine local Next.js address
    // Android emulator maps localhost host machine to 10.0.2.2
    String nextjsUrl = "http://localhost:3020";
    try {
      if (Platform.isAndroid) {
        nextjsUrl = "http://10.0.2.2:3020";
      }
    } catch (_) {
      // Fallback for Web/Desktop platforms
      nextjsUrl = "http://localhost:3020";
    }

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF090A0F))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Can update loading state if needed
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _errorMessage = "Gagal memuat halaman: ${error.description}";
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(nextjsUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Liveness Portal',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        backgroundColor: const Color(0xFF111827),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            if (_hasPermission && _errorMessage.isEmpty)
              WebViewWidget(controller: _controller),
            if (_isLoading && _errorMessage.isEmpty)
              const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
                    ),
                    SizedBox(height: 16),
                    Text('Menghubungkan ke portal liveness...',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            if (_errorMessage.isNotEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Color(0xFFF43F5E),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage,
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _errorMessage = "";
                            _isLoading = true;
                          });
                          _checkCameraPermission();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: const Color(0xFF090A0F),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Coba Otorisasi Lagi'),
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
