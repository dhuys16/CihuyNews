import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/models/news_article.dart';

class DetailController extends GetxController {
  late NewsArticle article;

  @override
  void onInit() {
    super.onInit();
    article = Get.arguments as NewsArticle;
  }

  Future<void> openArticleUrl() async {
    if (article.url != null && article.url!.isNotEmpty) {
      final Uri uri = Uri.parse(article.url!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        Get.snackbar("Error", "Could not launch url");
      }
    }
  }
}
