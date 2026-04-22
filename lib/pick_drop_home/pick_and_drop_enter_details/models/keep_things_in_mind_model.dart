class ThingsToKeepInMindResponseModel {
  final String title;
  final List<NoteKeepInModel> noteKeepInModel;

  ThingsToKeepInMindResponseModel({
      required this.title,
    required this.noteKeepInModel,
  });

  factory ThingsToKeepInMindResponseModel.fromJson(Map<String, dynamic> json) {
    return ThingsToKeepInMindResponseModel(
          title: json['title'] ?? 'Things to keep in mind',
      noteKeepInModel: (json['data'] as List<dynamic>? ?? [])
          .map((e) => NoteKeepInModel.fromJson(e))
          .toList(),
    );
  }
}

class NoteKeepInModel {
  final String id;
  final String image;
  final String note;

  NoteKeepInModel({
    required this.id,
    required this.image,
    required this.note,
  });

  factory NoteKeepInModel.fromJson(Map<String, dynamic> json) {
    return NoteKeepInModel(
      id: json['id'] ?? '',
      image: json['image'] ?? '',
      note: json['note'] ?? '',
    );
  }
}
