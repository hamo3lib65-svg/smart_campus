import 'package:hive/hive.dart';

class ClassEntry {
  ClassEntry({required this.course, required this.day, required this.time, required this.room});
  final String course;
  final String day;
  final String time;
  final String room;
}

class ClassEntryAdapter extends TypeAdapter<ClassEntry> {
  @override
  final int typeId = 1;

  @override
  ClassEntry read(BinaryReader reader) {
    return ClassEntry(
      course: reader.readString(),
      day: reader.readString(),
      time: reader.readString(),
      room: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, ClassEntry obj) {
    writer.writeString(obj.course);
    writer.writeString(obj.day);
    writer.writeString(obj.time);
    writer.writeString(obj.room);
  }
}
