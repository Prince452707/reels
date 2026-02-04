import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/reels_controller.dart';
import '../widgets/reel_item.dart';

class ReelsPage extends StatelessWidget {
  const ReelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReelsController());

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Reels',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        }

        return PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: controller.reels.length,
          onPageChanged: controller.onPageChanged,
          
          physics: const BouncingScrollPhysics(),
         
          allowImplicitScrolling: true,
          itemBuilder: (context, index) {
            return ReelItem(index: index, reel: controller.reels[index]);
          },
        );
      }),
    );
  }
}
