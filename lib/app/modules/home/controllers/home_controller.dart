import 'package:get/get.dart';
import 'package:cihuy_news/app/data/models/news_article.dart';
import 'package:cihuy_news/app/data/services/news_service.dart';

class HomeController extends GetxController {
  final NewsService _newsService = NewsService();
  var articles = <NewsArticle>[].obs;
  var isLoading = true.obs;

  final categories = [
    'All',
    'Business',
    'Entertainment',
    'Health',
    'Science',
    'Sports',
    'Technology',
  ];

  var selectedCategory = 'all'.obs;

  @override
  void onInit() {
    getNews();
    super.onInit();
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
    getNews();
  }

  void getNews() async {
    try {
      isLoading(true);

      // Bersihkan list lama kalau mau refresh data
      articles.clear();

      dynamic response;
      if (selectedCategory.value == 'all') {
        response = await _newsService.getNews();
      } else {
        response = await _newsService.getNewsByCategory(
          selectedCategory.value.toLowerCase()
          );
      }

      if (response != null) {
        // Data tidak null, update artikel
        articles.assignAll(response.articles);
      } else {
        // Opsional: Tampilkan snackbar kalau data kosong
        Get.snackbar("Info", "Tidak ada berita ditemukan");
      }
    } catch (e) {
      // Penting: Tangkap error jika network gagal
      Get.snackbar("Error", "Gagal mengambil data: $e");
    } finally {
      isLoading(false);
    }
  }


}
