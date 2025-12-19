import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/track.dart';

class ApiService {
  static const String _base = 'https://api.spotify.com/v1/search';

  // token should be restarted every 30mins cuz t dies and here is the terminal command to get new token just paste it down "(Invoke-RestMethod -Uri "https://accounts.spotify.com/api/token" -Method Post -Body "grant_type=client_credentials&client_id=3416526a723f43ecaf0762d739ee7d8f&client_secret=c7aa89805df440e78ae8e2fb4916392b" -ContentType "application/x-www-form-urlencoded").access_token"
  static const String _token =
      'BQDSJbtTjaGv7WxdY6gD9posgV50z0z5BLl-1MYa_U7ZchAUH74BFNosST_cJj3qu1f5VAq01-lXfTU9r-2fvWoxVHqT2lYFfbVvS5PG1GwMQVVtBrWkprA3s2wgonX-K27H2ns8x8A';

  Future<List<Track>> searchTracks(String query) async {
    if (query.trim().isEmpty) return [];

    final response = await http.get(
      Uri.parse('$_base?q=${Uri.encodeComponent(query)}&type=track&limit=10'),
      headers: {'Authorization': 'Bearer $_token'},
    );

    if (response.statusCode == 200) {
      final items = jsonDecode(response.body)['tracks']['items'] as List;
      return items.map((t) => Track.fromJson(t)).toList();
    } else {
      throw Exception('Failed to load tracks');
    }
  }
}
