import 'package:get/get.dart';
import '../bindings/practice_binding.dart';
import '../views/practice_list_screen.dart';
import '../views/add_practice_screen.dart';

class Routes {
  static const practiceList = '/practice-list';
  static const addPractice = '/add-practice';
}

class AppRoutes {
  static final routes = [
    GetPage(
      name: Routes.practiceList,
      page: () => PracticeListScreen(),
      binding: PracticeBinding(),
    ),
    GetPage(
      name: Routes.addPractice,
      page: () => AddPracticeScreen(),
      binding: PracticeBinding(),
    ),
  ];
}
