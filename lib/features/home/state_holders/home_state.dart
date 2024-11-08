import 'package:get/get.dart';
import 'package:sqlite_practice/core/data/local/local_db_repository.dart';
import 'package:sqlite_practice/features/shared/models/notes_model.dart';

class HomeState extends GetxController {
  final List<NotesModel> _noteList = [];

  final LocalDBRepository _localDBRepository;

  List<NotesModel> get noteList => _noteList;

  HomeState(LocalDBRepository localDBRepository)
      : _localDBRepository = localDBRepository;

  Future<bool> readAllNotes() async {
    bool responseStatus = false;
    List<Map<String, dynamic>> jsonList = await _localDBRepository.readAll(
      _localDBRepository.noteTableName,
      //new push
    );
    if (jsonList.isNotEmpty) {
      for (Map<String, dynamic> json in jsonList) {
        _noteList.add(NotesModel.fromJson(json));
      }
      update();
      responseStatus = true;
    }
    return responseStatus;
  }

  Future<bool> addTask(
      {required String title, required String description}) async {
    bool responseStatus = false;
    Map<String, dynamic> taskData = {
      "title": title,
      "description": description,
    };
    responseStatus = await _localDBRepository.write(
      tableName: _localDBRepository.noteTableName,
      jsonData: taskData,
    );
    if(responseStatus){
      NotesModel notesModel = NotesModel(title, description);
      noteList.add(notesModel);
      update();
    }
    return responseStatus;
  }
}
