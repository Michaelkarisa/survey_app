import 'package:flutter/material.dart';
import 'package:survey_app/question_widget.dart';
import 'package:survey_app/storage_service.dart';
import 'package:survey_app/submission.dart';
import 'package:survey_app/survey.dart';

class SurveyFillScreen extends StatefulWidget {
  final Survey survey;

  const SurveyFillScreen({super.key, required this.survey});

  @override
  State<SurveyFillScreen> createState() => _SurveyFillScreenState();
}

class _SurveyFillScreenState extends State<SurveyFillScreen> {
  int currentQuestionIndex = 0;
  Map<String, String> answers = {};
  bool isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    final question = widget.survey.questions[currentQuestionIndex];
    final isLastQuestion = currentQuestionIndex == widget.survey.questions.length - 1;
    final isFirstQuestion = currentQuestionIndex == 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.survey.title),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Progress indicator
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.teal.shade50,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${currentQuestionIndex + 1} of ${widget.survey.questions.length}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.teal.shade900,
                      ),
                    ),
                    Text(
                      '${((currentQuestionIndex + 1) / widget.survey.questions.length * 100).toInt()}%',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.teal.shade900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (currentQuestionIndex + 1) / widget.survey.questions.length,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.teal),
                ),
              ],
            ),
          ),

          // Question content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: QuestionWidget(
                question: question,
                currentAnswer: answers[question.id],
                onAnswerChanged: (value) {
                  setState(() {
                    answers[question.id] = value;
                  });
                },
              ),
            ),
          ),

          // Navigation buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  offset: const Offset(0, -2),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Row(
              children: [
                if (!isFirstQuestion)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _goToPreviousQuestion,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Previous'),
                    ),
                  ),
                if (!isFirstQuestion) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isSubmitting ? null : () {
                      if (isLastQuestion) {
                        _submitSurvey();
                      } else {
                        _goToNextQuestion();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: isSubmitting
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : Text(isLastQuestion ? 'Submit' : 'Next'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _goToPreviousQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
      });
    }
  }

  void _goToNextQuestion() {
    final question = widget.survey.questions[currentQuestionIndex];

    // Validate required fields
    if (question.required && (answers[question.id]?.isEmpty ?? true)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This question is required'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (currentQuestionIndex < widget.survey.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
  }

  Future<void> _submitSurvey() async {
    final question = widget.survey.questions[currentQuestionIndex];

    // Validate last question
    if (question.required && (answers[question.id]?.isEmpty ?? true)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This question is required'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Check if all required questions are answered
    for (var q in widget.survey.questions) {
      if (q.required && (answers[q.id]?.isEmpty ?? true)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please answer all required questions: ${q.label}'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }

    setState(() {
      isSubmitting = true;
    });

    try {
      final submission = Submission(
        id: '${widget.survey.id}_${DateTime.now().millisecondsSinceEpoch}',
        surveyId: widget.survey.id,
        surveyTitle: widget.survey.title,
        answers: answers,
        timestamp: DateTime.now(),
      );

      await StorageService.saveSubmission(submission);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Survey submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving submission: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
      }
    }
  }
}