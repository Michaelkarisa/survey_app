import 'package:hive/hive.dart';
import '../submission.dart';

class SubmissionAdapter extends TypeAdapter<Submission> {
  @override
  final int typeId = 0;

  @override
  Submission read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Submission(
      id: fields[0] as String,
      surveyId: fields[1] as String,
      surveyTitle: fields[2] as String, // ✅ Field index 2
      answers: (fields[3] as Map).map((k, v) => MapEntry(k as String, v)),
      timestamp: fields[4] as DateTime,
      synced: fields[5] as bool? ?? false, // ✅ Field index 5
    );
  }

  @override
  void write(BinaryWriter writer, Submission obj) {
    writer
      ..writeByte(6) // ✅ MUST match actual field count (0-5 = 6 fields)
      ..writeByte(0)..write(obj.id)
      ..writeByte(1)..write(obj.surveyId)
      ..writeByte(2)..write(obj.surveyTitle) // ✅ Write surveyTitle
      ..writeByte(3)..write(obj.answers)
      ..writeByte(4)..write(obj.timestamp)
      ..writeByte(5)..write(obj.synced);
  }
}