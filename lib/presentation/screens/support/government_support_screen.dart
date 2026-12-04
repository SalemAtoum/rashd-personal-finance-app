import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rashd1/presentation/screens/support/quiz_screen.dart';
import 'package:rashd1/presentation/screens/support/video_player_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/government_support_entity.dart';
import '../../../domain/entities/educational_content_entity.dart';
import '../../../domain/entities/services/government_support_service.dart';
import '../../../data/datasources/local/mock_data_service.dart';
import '../../providers/app_providers.dart';
// استيراد شاشة المساعد الضريبي الجديدة ✨
// تأكد من المسار الصحيح ✨

class GovernmentSupportScreen extends ConsumerWidget {
  const GovernmentSupportScreen({super.key});

void _handleNavigation(BuildContext context, WidgetRef ref, EducationalContentEntity item) {
    if (item.type == ContentType.video) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => VideoPlayerScreen(content: item)),
      );
    } else if (item.type == ContentType.quiz && item.questions != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => QuizScreen(content: item)),
      );
    }
  }
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = MockDataService.instance.currentUser;
    final supports = MockDataService.instance.availableSupport;
    final academyContentAsync = ref.watch(academyContentProvider);
    final userPoints = ref.watch(userPointsProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('مركز المعرفة والدعم', style: AppTextStyles.headlineMedium),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'أكاديمية رَشْد 🎓'),
              Tab(text: 'الدعم الحكومي 🏛️'),
            ],
          ),
        ),
       
        body: TabBarView(
          children: [
            _buildAcademyTab(context, ref, academyContentAsync, userPoints),
            _buildGovernmentTab(context, supports, user),
          ],
        ),
      ),
    );
  }

  // تحديث دالة تبويب الأكاديمية ✨
  Widget _buildAcademyTab(BuildContext context, WidgetRef ref, AsyncValue<List<EducationalContentEntity>> contentAsync, int points) {
    return Column(
      children: [
        _buildPointsHeader(points), // الشريط الأزرق اللي طالع عندك في الصورة
        Expanded(
          child: contentAsync.when(
            data: (items) => ListView.builder(
  padding: const EdgeInsets.only(
    left: 20, 
    right: 20, 
    top: 10, 
    bottom: 110, // زيادة المسافة هنا لتبتعد عن الـ FAB ✨
  ),
  itemCount: items.length,
  itemBuilder: (context, index) => _buildAcademyCard(context, ref, items[index])
      .animate().fadeIn(delay: (index * 150).ms),
    ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const Center(child: Text('خطأ في تحميل المحتوى')),
          ),
        ),
      ],
    );
  }
  
  Widget _buildPointsHeader(int points) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 100, // زيادة الارتفاع ليعطي مساحة بصرية ✨
      child: Stack(
        children: [
          // 1. الخلفية مع تدرج فخم وظلال ناعمة
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(24), // توحيد الحواف لـ 24 ✨
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            child: Row(
              children: [
                // 2. أيقونة النجمة المتوهجة (مستوحاة من اللوجو)
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.auto_awesome_rounded, color: Colors.amber, size: 32),
                ).animate(onPlay: (controller) => controller.repeat())
                 .shimmer(duration: 2.seconds, color: Colors.white30), // لمعة مستمرة ✨

                const SizedBox(width: 16),

                // 3. النصوص بتنسيق هرمي
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('نجم رَشْد المالي', 
                        style: AppTextStyles.labelLarge.copyWith(color: Colors.white, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('أنت الآن في المستوى البرونزي', 
                        style: AppTextStyles.bodySmall.copyWith(color: Colors.white70)),
                    ],
                  ),
                ),

                // 4. عرض الرصيد بشكل ضخم واحترافي
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('$points', 
                      style: AppTextStyles.amountLarge.copyWith(fontSize: 32, letterSpacing: 0)),
                    Text('نقطة مهارة', 
                      style: AppTextStyles.labelSmall.copyWith(color: Colors.white60, fontSize: 9)),
                  ],
                ),
              ],
            ),
          ),
          
          // 5. لمسة جمالية: خطوط تقنية خفيفة في الخلفية (اختياري)
          Positioned(
            right: -20,
            top: -20,
            child: Icon(Icons.star, size: 100, color: Colors.white.withOpacity(0.03)),
          ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: 0.1);
  }

  Widget _buildAcademyCard(BuildContext context, WidgetRef ref, EducationalContentEntity item) {
    bool isVideo = item.type == ContentType.video;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          // ── منطقة الصورة الحقيقية (Thumbnail) ✨ ──
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                child: Image.network(
                  item.thumbnailUrl, // الصورة من الـ Entity
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // في حال فشل التحميل، تظهر خلفية ملونة
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 160,
                    color: AppColors.primary.withOpacity(0.1),
                    child: const Icon(Icons.broken_image_outlined, color: AppColors.primary),
                  ),
                ),
              ),
              // طبقة شفافة داكنة فوق الصورة لإبراز الأيقونة
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                ),
              ),
              // أيقونة الفيديو أو الاختبار ✨
              Icon(
                isVideo ? Icons.play_circle_fill_rounded : Icons.quiz_rounded,
                color: Colors.white,
                size: 50,
              ).animate().scale(delay: 200.ms),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: AppTextStyles.labelLarge.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(item.description, style: AppTextStyles.bodySmall, maxLines: 2),
                const SizedBox(height: 20),
                
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _handleNavigation(context, ref, item), // دالة التنقل الذكية ✨
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isVideo ? AppColors.primary : const Color(0xFFB8860B), // تمييز الاختبارات بالذهبي
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(isVideo ? 'شاهد وتعلم' : 'ابدأ التحدي الآن', 
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── تبويب الدعم الحكومي ──────────────────────
  Widget _buildGovernmentTab(BuildContext context, List<GovernmentSupportEntity> supports, dynamic user) {
    return ListView.builder(
      padding: const EdgeInsets.only(
      left: 20, 
      right: 20, 
      top: 20, 
      bottom: 110, // نفس المسافة لضمان التناسق ✨
    ),
      itemCount: supports.length,
      itemBuilder: (context, index) {
        final item = supports[index];
        final eligibility = GovernmentSupportService.checkEligibility(user: user, support: item);
        return _buildSupportCard(context, item, eligibility);
      },
    );
  }

  Widget _buildSupportCard(BuildContext context, GovernmentSupportEntity item, Map<String, dynamic> eligibility) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.title, style: AppTextStyles.labelLarge),
          const SizedBox(height: 12),
          ElevatedButton(
  onPressed: () async {
    final Uri url = Uri.parse('https://takaful.naf.gov.jo'); // 2. الرابط الرسمي ✨
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('تعذر فتح الرابط $url');
    }
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.grey[500], // نفس اللون اللي في صورتك
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  ),
  child: const Text('تقديم الآن', style: TextStyle(color: Colors.white)),
)
        ],
      ),
    );
  }
}