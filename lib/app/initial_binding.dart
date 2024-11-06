import 'package:get/get.dart';
import 'package:sqlite_practice/features/state_holders/home_state.dart';

class InitialBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(HomeState());
  }
}