import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cihuy_news/app/data/models/news_article.dart';
import 'package:cihuy_news/app/data/services/news_service.dart';

class CariController extends GetxController {
  final NewsService newsService = NewsService();
  final TextEditingController searchController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final RxString validationMessage = ''.obs;
  final RxBool isSearching = false.obs;

  final RxList<NewsArticle> foundArticles = <NewsArticle>[].obs;
  final RxBool hasSearched = false.obs;

  final searchText = ''.obs;

  // Dummy recents for UI demo
  final recentSearches = <String>[
    'Flutter tutorials',
    'GetX state management',
    'News api integration',
    'Dart null safety',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    // Listen to changes
    searchController.addListener(() {
      searchText.value = searchController.text;
    });
  }

  void addToRecent(String query) {
    if (!recentSearches.contains(query)) {
      recentSearches.insert(0, query);
    }
    // Optional: Trigger search automatically when adding to recent/submitting
    // onSearch();
  }

  @override
  void onClose() {
    searchController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  void onSearch(String query) async {
    if (query.isEmpty) {
      Get.snackbar('Error', 'Masukkan kata kunci');
      return;
    }
    isSearching.value = true;
    hasSearched.value = true;
    foundArticles.clear();
    FocusManager.instance.primaryFocus?.unfocus();

    try {
      final response = await newsService.getNewsSearch(query);
      if (response != null && response.status == 'ok') {
        foundArticles.assignAll(response.articles);
      }
    } catch (e) {
      Get.snackbar('Error bang', 'Gagal mencari berita: $e');
    } finally {
      isSearching.value = false;
    }
  }

  void clearSearch() {
    searchController.clear();
    foundArticles.clear();
    isSearching.value = false;
    hasSearched.value = false;
    validationMessage.value = '';
  }
}
