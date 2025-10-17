import 'package:flutter/material.dart';

class CardModel {
  final String? id;
  final String? title;
  final String? subtitle;
  final int? wisdomStreak;
  final int? memoriesCaptured;
  final String? legacyStartDate;
  final int? selectedGradientIndex;
  final List<Color>? gradientColors;

  CardModel({this.id, this.title, this.subtitle, this.wisdomStreak, this.memoriesCaptured, this.legacyStartDate, this.selectedGradientIndex, this.gradientColors});

  factory CardModel.empty() => CardModel(id: '', title: '', subtitle: '', wisdomStreak: 0, memoriesCaptured: 0, legacyStartDate: '', selectedGradientIndex: 0, gradientColors: const []);

  CardModel copyWith({String? id, String? title, String? subtitle, int? wisdomStreak, int? memoriesCaptured, String? legacyStartDate, int? selectedGradientIndex, List<Color>? gradientColors}) {
    return CardModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      wisdomStreak: wisdomStreak ?? this.wisdomStreak,
      memoriesCaptured: memoriesCaptured ?? this.memoriesCaptured,
      legacyStartDate: legacyStartDate ?? this.legacyStartDate,
      selectedGradientIndex: selectedGradientIndex ?? this.selectedGradientIndex,
      gradientColors: gradientColors ?? this.gradientColors,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'wisdomStreak': wisdomStreak,
      'memoriesCaptured': memoriesCaptured,
      'legacyStartDate': legacyStartDate,
      'selectedGradientIndex': selectedGradientIndex,
    };
  }

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      wisdomStreak: json['wisdomStreak'],
      memoriesCaptured: json['memoriesCaptured'],
      legacyStartDate: json['legacyStartDate'],
      selectedGradientIndex: json['selectedGradientIndex'],
    );
  }
}

class GradientOption {
  final int index;
  final List<Color> colors;
  final String name;

  GradientOption({required this.index, required this.colors, required this.name});
}
