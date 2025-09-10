import 'package:get/get.dart';

class LanguageController extends GetxController {
  final List<String> languages = [
    "English (US)",
    "Indonesia",
    "Afghanistan",
    "Algeria",
    "Malaysia",
    "Arabic",
  ];

  final List<String> flags = [
    "assets/images/english_us.png",
    "assets/images/indonesia.png",
    "assets/images/afghanistan.png",
    "assets/images/algeria.png",
    "assets/images/malaysia.png",
    "assets/images/arabic.png",
  ];

  var selectedIndex = 0.obs;

  void selectLanguage(int index) {
    selectedIndex.value = index;
  }

  String get selectedLanguage => languages[selectedIndex.value];

  String get selectedFlag => flags[selectedIndex.value];
}
