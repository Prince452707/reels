import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:get/get.dart';
import '../../models/reel_model.dart';
import '../../controllers/reels_controller.dart';

class ReelItem extends StatelessWidget {
  final int index;
  final ReelModel reel;

  const ReelItem({super.key, required this.index, required this.reel});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
  
        GetBuilder<ReelsController>(
          id: 'video_$index',
          builder: (controller) {
            final videoController = controller.controllers[index];
            if (videoController != null &&
                videoController.value.isInitialized) {
              return Center(
                child: AspectRatio(
                  aspectRatio: videoController.value.aspectRatio,
                  child: VideoPlayer(videoController),
                ),
              );
            } else {
      
              return Container(
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.play_circle_outline,
                        color: Colors.white.withOpacity(0.3),
                        size: 80,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Loading...',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),

  
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.5),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withOpacity(0.5),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0, 0.2, 0.8, 1],
              ),
            ),
          ),
        ),

    
        Positioned(
          right: 15,
          bottom: 100,
          child: Column(
            children: [
              _buildActionButton(
                Icons.favorite,
                reel.likes.toString(),
                color: reel.isLiked ? Colors.red : Colors.white,
              ),
              const SizedBox(height: 20),
              _buildActionButton(Icons.comment, reel.comments.toString()),
              const SizedBox(height: 20),
              _buildActionButton(Icons.share, 'Share'),
              const SizedBox(height: 20),
              const CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(Icons.music_note, color: Colors.black),
              ),
            ],
          ),
        ),

      
        Positioned(
          left: 15,
          bottom: 30,
          right: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.grey[600],
                    child:
                        reel.profileImg.isNotEmpty &&
                            reel.profileImg.startsWith('http')
                        ? ClipOval(
                            child: Image.network(
                              reel.profileImg,
                              width: 36,
                              height: 36,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  color: Colors.white,
                                  size: 20,
                                );
                              },
                            ),
                          )
                        : Icon(Icons.person, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    reel.userName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      'Follow',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                reel.description,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.music_note, color: Colors.white, size: 16),
                  const SizedBox(width: 5),
                  const Text(
                    'Original Audio - neon_dancer',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label, {
    Color color = Colors.white,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 35),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
