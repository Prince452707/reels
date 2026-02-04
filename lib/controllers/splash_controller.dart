import 'package:get/get.dart';
import '../data/repositories/video_repository.dart';
import '../view/pages/reels_page.dart';

class SplashController extends GetxController {
  final VideoRepository _repository = VideoRepository();

  final RxDouble logoSize = 80.0.obs;
  final RxDouble loadingProgress = 0.0.obs;
  final RxString loadingText = 'Initializing...'.obs;

  @override
  void onInit() {
    super.onInit();
    _startSplashAnimation();
    _preloadData();
  }

  void _startSplashAnimation() {
  
    Future.delayed(const Duration(milliseconds: 300), () {
      logoSize.value = 100.0;
    });

    
    final loadingMessages = [
      'Initializing...',
      'Loading videos...',
      'Preparing content...',
      'Almost ready...',
      'Launching...',
    ];

    for (int i = 0; i < loadingMessages.length; i++) {
      Future.delayed(Duration(milliseconds: 800 + (i * 600)), () {
        if (i < loadingMessages.length) {
          loadingText.value = loadingMessages[i];
          loadingProgress.value = (i + 1) / loadingMessages.length;
        }
      });
    }
  }

  Future<void> _preloadData() async {
    try {
    
      await _repository.fetchReels();

   
      Future.delayed(const Duration(seconds: 3), () {
        Get.off(() => const ReelsPage(), transition: Transition.fadeIn);
      });
    } catch (e) {
      print('Error during preload: $e');
    
      Future.delayed(const Duration(seconds: 3), () {
        Get.off(() => const ReelsPage(), transition: Transition.fadeIn);
      });
    }
  }
}
