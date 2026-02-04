import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../data/repositories/video_repository.dart';
import '../models/reel_model.dart';

class ReelsController extends GetxController {
  final VideoRepository _repository = VideoRepository();

  final RxList<ReelModel> reels = <ReelModel>[].obs;
  final RxInt currentIndex = 0.obs;
  final RxBool isLoading = true.obs;

 
  final Map<int, VideoPlayerController> controllers = {};

  @override
  void onInit() {
    super.onInit();
    loadReels();
  }

  Future<void> loadReels() async {
    try {
      isLoading.value = true;

      
      final fetchedReels = await _repository.fetchReels();
      reels.assignAll(fetchedReels);

      if (reels.isNotEmpty) {
 
        await _initializeController(0);

      
        if (reels.length > 1) {
          _initializeController(1);
        }

    
        if (reels.length > 2) {
          Future.delayed(const Duration(milliseconds: 500), () {
            _initializeController(2);
          });
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _initializeController(int index) async {
    if (controllers.containsKey(index) || index >= reels.length) return;

    final url = reels[index].videoUrl;

    try {
     
      VideoPlayerController controller;

      if (url.startsWith('http')) {
    
        controller = VideoPlayerController.networkUrl(Uri.parse(url));
      } else {
      
        controller = VideoPlayerController.networkUrl(Uri.parse(url));
      }

    
      await controller.initialize();
      controller.setLooping(true);

      controllers[index] = controller;
      update(['video_$index']); 

      
      if (index == currentIndex.value) {
        controller.play();
      }
    } catch (e) {
      print('Error initializing controller at index $index: $e');
    }
  }

  void onPageChanged(int index) {
  
    controllers[currentIndex.value]?.pause();

    currentIndex.value = index;

   
    if (controllers.containsKey(index)) {
      controllers[index]?.play();
    } else {
    
      _initializeController(index).then((_) {
        if (currentIndex.value == index) {
          controllers[index]?.play();
        }
      });
    }

 
    _preloadAdjacentVideos(index);

  
    _disposeOldControllers(index);
  }

  void _preloadAdjacentVideos(int currentIndex) {

    for (int i = 1; i <= 2; i++) {
      final nextIndex = currentIndex + i;
      if (nextIndex < reels.length && !controllers.containsKey(nextIndex)) {
        _initializeController(nextIndex);
      }
    }


    final prevIndex = currentIndex - 1;
    if (prevIndex >= 0 && !controllers.containsKey(prevIndex)) {
      _initializeController(prevIndex);
    }
  }

  void _disposeOldControllers(int index) {
    final keysToRemove = controllers.keys
        .where((key) => (key - index).abs() > 2)
        .toList();
    for (var key in keysToRemove) {
      controllers[key]?.dispose();
      controllers.remove(key);
    }
  }

  @override
  void onClose() {
    for (var controller in controllers.values) {
      controller.dispose();
    }
    super.onClose();
  }
}
