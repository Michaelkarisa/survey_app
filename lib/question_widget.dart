import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:survey_app/questions.dart';

class QuestionWidget extends StatelessWidget {
  final Question question;
  final String? currentAnswer;
  final Function(String) onAnswerChanged;

  const QuestionWidget({
    super.key,
    required this.question,
    required this.currentAnswer,
    required this.onAnswerChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (question.required)
          const Text(
            '* Required',
            style: TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        const SizedBox(height: 24),
        _buildQuestionInput(context),
      ],
    );
  }

  Widget _buildQuestionInput(BuildContext context) {
    switch (question.type) {
      case QuestionType.shortText:
        return _buildTextInput();
      case QuestionType.number:
        return _buildNumberInput();
      case QuestionType.yesNo:
        return _buildYesNoInput();
      case QuestionType.singleSelect:
        return _buildSingleSelectInput();
    }
  }

  Widget _buildTextInput() {
    return TextField(
      controller: TextEditingController(text: currentAnswer),
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter your answer',
      ),
      maxLines: 3,
      onChanged: onAnswerChanged,
    );
  }

  Widget _buildNumberInput() {
    return TextField(
      controller: TextEditingController(text: currentAnswer),
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter a number',
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onAnswerChanged,
    );
  }

  Widget _buildYesNoInput() {
    return Column(
      children: [
        RadioListTile<String>(
          title: const Text('Yes'),
          value: 'Yes',
          groupValue: currentAnswer,
          onChanged: (value) {
            if (value != null) onAnswerChanged(value);
          },
        ),
        RadioListTile<String>(
          title: const Text('No'),
          value: 'No',
          groupValue: currentAnswer,
          onChanged: (value) {
            if (value != null) onAnswerChanged(value);
          },
        ),
      ],
    );
  }

  Widget _buildSingleSelectInput() {
    return Column(
      children: question.options!.map((option) {
        return RadioListTile<String>(
          title: Text(option),
          value: option,
          groupValue: currentAnswer,
          onChanged: (value) {
            if (value != null) onAnswerChanged(value);
          },
        );
      }).toList(),
    );
  }
}