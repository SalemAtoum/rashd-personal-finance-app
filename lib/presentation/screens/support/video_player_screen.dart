import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/educational_content_entity.dart';
import '../../providers/app_providers.dart';

class VideoPlayerScreen extends ConsumerStatefulWidget {
  final EducationalContentEntity content;
  const VideoPlayerScreen({super.key, required this.content});

  @override
  ConsumerState<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends ConsumerState<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  // ignore: unused_field
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    // 1. استخراج الـ ID بطريقة آمنة ✨
    final videoId = YoutubePlayer.convertUrlToId(widget.content.videoUrl ?? "");
    
    // 2. إعدادات المحرك لضمان التوافق ✨
    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? "dQw4w9WgXcQ", // فيديو افتراضي في حال فشل الرابط
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        isLive: false,
        forceHD: false,
        enableCaption: true,
        useHybridComposition: true, // مهم جداً لاستقرار الأندرويد ✨
      ),
    )..addListener(_onPlayerStateChange);
  }

  void _onPlayerStateChange() {
    if (mounted && _controller.value.isReady) {
      setState(() { _isPlayerReady = true; });
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // إغلاق المحرك ضروري لتجنب تسريب الذاكرة ✨
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),
      body: ListView( 
        physics: const BouncingScrollPhysics(),
        children: [
          // 1. مشغل الفيديو مع تغليفه بـ Container لضبط الأبعاد ✨
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: AppColors.primary,
            onReady: () => _isPlayerReady = true,
          ),
          
          // 2. تفاصيل الفيديو تحت المشغل
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.content.title, style: AppTextStyles.headlineSmall),
                const SizedBox(height: 12),
                Text(widget.content.description, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 40),
                
                // 3. زر "أنهيت المشاهدة" لكسب النقاط ✨
                ElevatedButton(
                  onPressed: () {
                    // إضافة النقاط للمستخدم في الـ Provider
                    ref.read(userPointsProvider.notifier).state += widget.content.rewardPoints;
                    
                    Navigator.pop(context); // العودة للخلف
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('أحسنت! كسبت ${widget.content.rewardPoints} نقطة رَشْد 🎉'),
                        backgroundColor: AppColors.primary,
                      )
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('أنهيت المشاهدة ✅', 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}