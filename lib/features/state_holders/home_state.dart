import 'package:get/get.dart';
import 'package:sqlite_practice/core/data/local/local_db_repository.dart';

class HomeState extends GetxController {
  List<Map<String, dynamic>> _noteList = [];

  final LocalDBRepository _localDBRepository;

  List<Map<String, dynamic>> get noteList => _noteList;

  HomeState(LocalDBRepository localDBRepository)
      : _localDBRepository = localDBRepository;

  Future<bool> readAllNotes() async {
    bool responseStatus = false;
    _noteList = await _localDBRepository.readAll(
      _localDBRepository.noteTableName,
    );
    if (_noteList.isNotEmpty) {
      update();
      responseStatus = true;
    }
    return responseStatus;
  }
}
