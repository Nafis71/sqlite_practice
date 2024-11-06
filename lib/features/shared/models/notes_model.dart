class NotesModel{
  String? title, description;
  NotesModel(this.title, this.description);

  NotesModel.fromJson(Map<String,dynamic> json){
    title = json['title'] ?? "Untitled";
    description = json['description'] ?? "";
  }

  Map<String,dynamic> toJson(){
    Map<String,dynamic> json = {};
    json['title'] = title;
    json['description'] = description;
    return json;
  }


}