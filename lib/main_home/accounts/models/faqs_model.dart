/*class FaqResponseModel {
  final List<FaqData> faqData;
  final String message;

  FaqResponseModel({
    required this.faqData,
    required this.message,
  });

  // factory FaqResponseModel.fromJson(Map<String, dynamic> json) {
  //   List<dynamic> dataList = json['data'];
  //   List<FaqData> faqDataList =
  //       dataList.map((data) => FaqData.fromJson(data)).toList();

  //   return FaqResponseModel(
  //     data: faqDataList,
  //     message: json['message'],
  //   );
  // }
   factory FaqResponseModel.emptyModel() =>
      FaqResponseModel(
          faqData: [],message: '');
  factory FaqResponseModel.fromJson(
          Map<String, dynamic> json) =>
      FaqResponseModel(
        faqData: List<FaqData>.from(json["data"]
            .map((x) => FaqResponseModel.fromJson(x))),
        message: '',
      );
}

class FaqData {
  final String question;
  final String answer;

  FaqData({
    required this.question,
    required this.answer,
  });

  factory FaqData.fromJson(Map<String, dynamic> json) {
    return FaqData(
      question: json['question'],
      answer: json['answer'],
    );
  }
} */


import 'dart:convert';

import 'package:equatable/equatable.dart';

class FaqResponseModel {
  final List<FAQItem> data;
  final String message;

  FaqResponseModel({
    required this.data,
    required this.message,
  });

  factory FaqResponseModel.fromJson(String source) =>
      FaqResponseModel.fromMap(json.decode(source));

  factory FaqResponseModel.fromMap(Map<String, dynamic> map) {
    return FaqResponseModel(
      data: List<FAQItem>.from(
          map['data'].map((x) => FAQItem.fromMap(x as Map<String, dynamic>))),
      message: map['message'],
    );
  }

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() {
    return {
      'data': data.map((x) => x.toMap()).toList(),
      'message': message,
    };
  }
}

class FAQItem extends Equatable {
  final String question;
  final String answer;

  const FAQItem({
    required this.question,
    required this.answer,
  });

  factory FAQItem.fromMap(Map<String, dynamic> map) {
    return FAQItem(
      question: map['question'],
      answer: map['answer'],
    );
  }

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() {
    return {
      'question': question,
      'answer': answer,
    };
  }

  @override
  List<Object?> get props => [question, answer];
}




