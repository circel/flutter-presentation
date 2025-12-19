import 'package:flutter/material.dart';
import '../models/track.dart';
import '../services/audio_service.dart';

class DetailScreen extends StatelessWidget {
  final Track track;
  const DetailScreen({super.key, required this.track});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(track.title), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(track.image, width: double.infinity, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(track.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(track.artist, style: const TextStyle(fontSize: 18, color: Colors.grey)),
                  const SizedBox(height: 16),
                  Text('Type: ${track.previewUrl.isEmpty ? 'No preview' : 'Has preview'}'),
                  const SizedBox(height: 24),
                  Center(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Play 30-sec preview'),
                      onPressed: track.previewUrl.isEmpty
                          ? null
                          : () => AudioService.play(track.previewUrl),
                    ),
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