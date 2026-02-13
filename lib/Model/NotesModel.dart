class Note {
  int? id;
  String title;
  String description;

  Note({this.id, required this.title, required this.description});

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{'title': title, 'description': description};
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      description: map['description'],
    );
  }
}
