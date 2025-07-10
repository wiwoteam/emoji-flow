import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mid_journal/src/models/entities/emoji.dart';

part 'mood.g.dart';
@JsonSerializable()
class Mood extends Equatable {
  final Emoji emoji;
  final String note;
  final DateTime date;

  const Mood({
    required this.emoji,
    required this.note,
    required this.date,
  });
  
  @override
  List<Object?> get props => [emoji, note, date];

  factory Mood.fromJson(Map<String, dynamic> json) => _$MoodFromJson(json);
  Map<String, dynamic> toJson() => _$MoodToJson(this);

  Color get getMoodBgColor {
    switch (emoji.emojiName) {
      case "Terrible":
        return const Color(0xFFFFE9E5);
      case "Bad":
        return const Color(0xFFE5EDFF);
      case "Neutral":
        return const Color(0xFFF4F6D5);
      case "Happy":
        return const Color(0xFFFFF7E5);
      case "Awesome":
        return const Color(0xFFFFE5F7);
      default:
        return const Color(0xFFFFE5F7);
    }
  }
}