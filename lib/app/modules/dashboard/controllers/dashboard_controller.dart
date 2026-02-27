import 'package:get/get.dart';

class DashboardController extends GetxController {
  //TODO: Implement DashboardController

  final pageIndex = 0.obs;

  void changePage(int index) {
    pageIndex.value = index;
  }

  final count = 0.obs;



  void increment() => count.value++;
}
