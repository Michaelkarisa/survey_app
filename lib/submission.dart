import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class Submission extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String surveyId;

  @HiveField(2)
  final String surveyTitle;

  @HiveField(3)
  final Map<String, dynamic> answers;

  @HiveField(4)
  final DateTime timestamp;

  @HiveField(5)
  bool synced;

  Submission({
    required this.id,
    required this.surveyId,
    required this.surveyTitle,
    required this.answers,
    required this.timestamp,
    this.synced = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surveyId': surveyId,
      'surveyTitle': surveyTitle,
      'answers': answers,
      'timestamp': timestamp.toIso8601String(),
      'synced': synced,
    };
  }
}