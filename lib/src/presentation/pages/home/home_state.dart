import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:mid_journal/gen/assets.gen.dart';
import 'package:mid_journal/src/enums/app_status.dart';
import 'package:mid_journal/src/models/entities/emoji.dart';
import 'package:mid_journal/src/models/entities/mood.dart';
import 'package:table_calendar/table_calendar.dart';
part 'home_state.g.dart';

@CopyWith(copyWithNull: true)
class HomeState extends Equatable {
  final AppStatus status;
  final List<Mood> moods;
  final List<Mood> allMoods;
  final Emoji? selectedEmoji;
  final List<Emoji> emojis;
  final DateTime selectedDay;
  final bool showLogMood;
  final int countWord;
  final CalendarFormat calendarFormat;

  const HomeState({
    required this.status,
    required this.moods,
    required this.allMoods,
    required this.selectedEmoji,
    required this.emojis,
    required this.selectedDay,
    required this.showLogMood,
    required this.countWord,
    required this.calendarFormat,
  });
  
  @override
  List<Object?> get props => [
    status,
    moods,
    allMoods,
    selectedEmoji,
    emojis,
    selectedDay,
    showLogMood,
    countWord,
    calendarFormat,
  ];

  factory HomeState.initial() => HomeState(
    status: AppStatus.loading,
    moods: const [],
    allMoods: const [],
    selectedEmoji: null,
    emojis: [Emoji.terrible(status: false), Emoji.bad(status: false), Emoji.neutral(status: false), Emoji.happy(status: false), Emoji.awesome(status: false)],
    selectedDay: DateTime.now(),
    showLogMood: false,
    countWord: 0,
    calendarFormat: CalendarFormat.week,
  );

  String get calendarIcon => calendarFormat == CalendarFormat.week ? Assets.images.icCalendar : Assets.images.icBottomHalfRectangle;
  bool get canSubmit => selectedEmoji != null && countWord > 0;
}