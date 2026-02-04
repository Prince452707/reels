import 'package:reels/models/reel_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VideoRepository {
  static const String _apiKey =
      '54510784-d7a60fec1b7da85b7b5c0a715'; 
  static const String _baseUrl = 'https://pixabay.com/api';

  Future<List<ReelModel>> fetchReels() async {
    return fetchReelsFromPixabay();
  }


  Future<List<ReelModel>> fetchReelsFromPixabay() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/videos?key=$_apiKey&per_page=10&video_type=film'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<ReelModel> reels = [];

        for (var hit in data['hits']) {
          reels.add(
            ReelModel(
              id: hit['id'].toString(),
              videoUrl:
                  hit['videos']['small']['url'] ??
                  hit['videos']['medium']['url'],
              userName: hit['user'] ?? 'unknown_user',
              profileImg:
                  (hit['userImageURL'] != null &&
                      hit['userImageURL'].toString().isNotEmpty)
                  ? hit['userImageURL'].toString()
                  : 'https://picsum.photos/seed/default/150/150.jpg',
              description: '${hit['tags']} #pixabay #video',
              likes: hit['likes'] ?? 0,
              comments: hit['comments'] ?? 0,
            ),
          );
        }

        return reels;
      } else {
        print('Failed to fetch from Pixabay: ${response.statusCode}');
        return _getFallbackReels();
      }
    } catch (e) {
      print('Error fetching from Pixabay: $e');
      return _getFallbackReels();
    }
  }

  
  List<ReelModel> _getFallbackReels() {
    return [
      ReelModel(
        id: '2',
        videoUrl:
            'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_2mb.mp4',
        userName: 'sample_account',
        profileImg: 'https://picsum.photos/seed/user2/150/150.jpg',
        description: 'Another sample video 📹 #sample #video',
        likes: 850,
        comments: 20,
      ),
      ReelModel(
        id: '3',
        videoUrl:
            'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_5mb.mp4',
        userName: 'test_profile',
        profileImg: 'https://picsum.photos/seed/user3/150/150.jpg',
        description: 'Testing video playback ▶️ #test #playback',
        likes: 2100,
        comments: 110,
      ),
    ];
  }
}
