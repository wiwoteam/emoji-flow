// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Mood _$MoodFromJson(Map<String, dynamic> json) => Mood(
      emoji: Emoji.fromJson(json['emoji'] as Map<String, dynamic>),
      note: json['note'] as String,
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$MoodToJson(Mood instance) => <String, dynamic>{
      'emoji': instance.emoji,
      'note': instance.note,
      'date': instance.date.toIso8601String(),
    };
