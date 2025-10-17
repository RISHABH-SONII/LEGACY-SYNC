class ListOfFavQueModel {
  bool? status;
  List<Questions>? data;

  ListOfFavQueModel({this.status, this.data});

  ListOfFavQueModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Questions.fromJson(v));
      });
    }
  }

  factory ListOfFavQueModel.empty() =>
      ListOfFavQueModel(status: false, data: []);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

  ListOfFavQueModel copyWith({bool? status, List<Questions>? data}) {
    return ListOfFavQueModel(
      status: status ?? this.status,
      data: data ?? this.data,
    );
  }
}

class Questions {
  String? questionTitle;
  int? moduleId;
  String? moduleTitle;
  String? moduleColorCode;
  List<Answers>? answers;

  Questions({
    this.questionTitle,
    this.moduleId,
    this.moduleTitle,
    this.moduleColorCode,
    this.answers,
  });

  factory Questions.empty() => Questions(
    questionTitle: '',
    moduleId: 0,
    moduleTitle: '',
    moduleColorCode: '',
    answers: [],
  );

  Questions.fromJson(Map<String, dynamic> json) {
    questionTitle = json['question_title'];
    moduleId = json['module_id'];
    moduleTitle = json['module_title'];
    moduleColorCode = json['module_color_code'];
    answers =
        json["answers"] == null
            ? null
            : (json["answers"] as List)
                .map((e) => Answers.fromJson(e))
                .toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_title'] = questionTitle;
    data['module_id'] = moduleId;
    data['module_title'] = moduleTitle;
    data['module_color_code'] = moduleColorCode;
    if (answers != null) {
      data['answers'] = answers?.map((e) => e.toJson()).toList();
    }
    return data;
  }

  Questions copyWith({
    String? questionTitle,
    int? moduleId,
    String? moduleTitle,
    String? moduleColorCode,
    List<Answers>? answers,
  }) {
    return Questions(
      questionTitle: questionTitle ?? this.questionTitle,
      moduleId: moduleId ?? this.moduleId,
      moduleTitle: moduleTitle ?? this.moduleTitle,
      moduleColorCode: moduleColorCode ?? this.moduleColorCode,
      answers: answers ?? this.answers,
    );
  }
}

class Answers {
  int? answerIdPK;
  int? answerType;
  String? answerText;
  dynamic answerMedia;
  String? createdAt;
  dynamic updatedAt;

  Answers({
    this.answerIdPK,
    this.answerType,
    this.answerText,
    this.answerMedia,
    this.createdAt,
    this.updatedAt,
  });

  Answers.fromJson(dynamic json) {
    answerIdPK = json['answer_id_PK'];
    answerType = json['answer_type'];
    answerText = json['answer_text'];
    answerMedia = json['answer_media'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['answer_id_PK'] = answerIdPK;
    map['answer_type'] = answerType;
    map['answer_text'] = answerText;
    map['answer_media'] = answerMedia;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

  Answers copyWith({
    int? answerIdPK,
    int? answerType,
    String? answerText,
    dynamic answerMedia,
    String? createdAt,
    dynamic updatedAt,
  }) => Answers(
    answerIdPK: answerIdPK ?? this.answerIdPK,
    answerType: answerType ?? this.answerType,
    answerText: answerText ?? this.answerText,
    answerMedia: answerMedia ?? this.answerMedia,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
