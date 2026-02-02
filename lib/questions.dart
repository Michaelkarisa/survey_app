class Question {
  final String id;
  final String label;
  final QuestionType type;
  final List<String>? options;
  final bool required;

  Question({
    required this.id,
    required this.label,
    required this.type,
    this.options,
    this.required = true,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      label: json['label'],
      type: QuestionType.values.firstWhere(
            (e) => e.toString() == 'QuestionType.${json['type']}',
      ),
      options: json['options'] != null
          ? List<String>.from(json['options'])
          : null,
      required: json['required'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'type': type.toString().split('.').last,
      'options': options,
      'required': required,
    };
  }
}

enum QuestionType {
  shortText,
  number,
  yesNo,
  singleSelect,
}