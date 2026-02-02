import 'package:survey_app/questions.dart';
import 'package:survey_app/survey.dart';

class SurveyService {
  static List<Survey> getSurveys() {
    return [
      Survey(
        id: 'survey_1',
        title: 'Community Health Assessment',
        description: 'Basic health and sanitation survey for community members',
        questions: [
          Question(
            id: 'q1',
            label: 'What is your name?',
            type: QuestionType.shortText,
          ),
          Question(
            id: 'q2',
            label: 'How many people live in your household?',
            type: QuestionType.number,
          ),
          Question(
            id: 'q3',
            label: 'Do you have access to clean drinking water?',
            type: QuestionType.yesNo,
          ),
          Question(
            id: 'q4',
            label: 'What is your primary source of water?',
            type: QuestionType.singleSelect,
            options: ['Tap water', 'Well', 'River/Stream', 'Bottled water', 'Other'],
          ),
          Question(
            id: 'q5',
            label: 'Do you have a toilet facility at home?',
            type: QuestionType.yesNo,
          ),
          Question(
            id: 'q6',
            label: 'What type of toilet facility do you have?',
            type: QuestionType.singleSelect,
            options: ['Flush toilet', 'Pit latrine', 'Composting toilet', 'None'],
            required: false,
          ),
        ],
      ),
      Survey(
        id: 'survey_2',
        title: 'Farmer Registration',
        description: 'Registration form for farmers in the cooperative',
        questions: [
          Question(
            id: 'q1',
            label: 'Full Name',
            type: QuestionType.shortText,
          ),
          Question(
            id: 'q2',
            label: 'Village/Location',
            type: QuestionType.shortText,
          ),
          Question(
            id: 'q3',
            label: 'Size of farm (in acres)',
            type: QuestionType.number,
          ),
          Question(
            id: 'q4',
            label: 'What is your main crop?',
            type: QuestionType.singleSelect,
            options: ['Maize', 'Rice', 'Wheat', 'Vegetables', 'Fruits', 'Other'],
          ),
          Question(
            id: 'q5',
            label: 'Do you use irrigation?',
            type: QuestionType.yesNo,
          ),
          Question(
            id: 'q6',
            label: 'Are you interested in training programs?',
            type: QuestionType.yesNo,
          ),
        ],
      ),
      Survey(
        id: 'survey_3',
        title: 'School Infrastructure Survey',
        description: 'Assessment of school facilities and resources',
        questions: [
          Question(
            id: 'q1',
            label: 'Name of School',
            type: QuestionType.shortText,
          ),
          Question(
            id: 'q2',
            label: 'Total number of students',
            type: QuestionType.number,
          ),
          Question(
            id: 'q3',
            label: 'Total number of teachers',
            type: QuestionType.number,
          ),
          Question(
            id: 'q4',
            label: 'Does the school have electricity?',
            type: QuestionType.yesNo,
          ),
          Question(
            id: 'q5',
            label: 'Does the school have a library?',
            type: QuestionType.yesNo,
          ),
          Question(
            id: 'q6',
            label: 'Condition of school buildings',
            type: QuestionType.singleSelect,
            options: ['Excellent', 'Good', 'Fair', 'Poor', 'Very Poor'],
          ),
          Question(
            id: 'q7',
            label: 'Are toilet facilities adequate?',
            type: QuestionType.yesNo,
          ),
        ],
      ),
    ];
  }

  static Survey? getSurveyById(String id) {
    try {
      return getSurveys().firstWhere((survey) => survey.id == id);
    } catch (e) {
      return null;
    }
  }
}