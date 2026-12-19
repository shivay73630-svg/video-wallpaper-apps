import 'package:flutter/material.dart';
import 'package:flutter_wallpaper_plus/flutter_wallpaper_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Video Wallpaper',
      theme: ThemeData(useMaterial3: true),
      home: const WallpaperPage(),
    );
  }
}

class WallpaperPage extends StatefulWidget {
  const WallpaperPage({super.key});

  @override
  State<WallpaperPage> createState() => _WallpaperPageState();
}

class _WallpaperPageState extends State<WallpaperPage> {
  String _status = 'Video select karo aur set karo';

  Future<void> _setVideoWallpaper() async {
    setState(() => _status = 'System chooser khul raha hai...');

    final result = await FlutterWallpaperPlus.setVideoWallpaper(
      source: WallpaperSource.url(
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      ),
      target: WallpaperTarget.home,
      enableAudio: false,
      loop: true,
    );

    setState(() {
      _status = result.success
          ? '✅ ${result.message}'
          : '❌ ${result.message}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Video Wallpaper')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_status, textAlign: TextAlign.center),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _setVideoWallpaper,
                icon: const Icon(Icons.wallpaper),
                label: const Text('Video Wallpaper Set Karo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
