import 'package:hive_flutter/hive_flutter.dart';
import 'package:survey_app/submission.dart';

import 'adapters/submission.g.dart';

class StorageService {
  static const String submissionsBoxName = 'submissions';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(SubmissionAdapter());
    await Hive.openBox<Submission>(submissionsBoxName);
  }

  static Box<Submission> getSubmissionsBox() {
    return Hive.box<Submission>(submissionsBoxName);
  }

  static Future<void> saveSubmission(Submission submission) async {
    final box = getSubmissionsBox();
    await box.put(submission.id, submission);
  }

  static List<Submission> getAllSubmissions() {
    final box = getSubmissionsBox();
    return box.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  static Submission? getSubmission(String id) {
    final box = getSubmissionsBox();
    return box.get(id);
  }

  static Future<void> deleteSubmission(String id) async {
    final box = getSubmissionsBox();
    await box.delete(id);
  }

  static Future<void> clearAllData() async {
    final box = getSubmissionsBox();
    await box.clear();
  }

  static int getSubmissionCount() {
    final box = getSubmissionsBox();
    return box.length;
  }

  static List<Submission> getSubmissionsBySurvey(String surveyId) {
    final box = getSubmissionsBox();
    return box.values
        .where((submission) => submission.surveyId == surveyId)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }
}