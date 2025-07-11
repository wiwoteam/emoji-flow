import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mid_journal/src/constants/pref_keys.dart';
import 'package:mid_journal/src/models/entities/emoji.dart';
import 'package:mid_journal/src/models/entities/mood.dart';
import 'package:mid_journal/src/presentation/pages/home/home_state.dart';
import 'package:mid_journal/src/services/local/pref_repository.dart';
import 'package:mid_journal/src/utils/datetime_utils.dart';
import 'package:mid_journal/src/utils/string_utils.dart';

class HomeCubit extends Cubit<HomeState> {
  final PrefRepository prefRepository;

  HomeCubit({required this.prefRepository}) : super(HomeState.initial());

  Future<void> initial() async {
    final dateMoodKey = StringUtils.getMoodKey(date: state.selectedDay);
    final List<Mood> moods = prefRepository.getMoods(dateMoodKey);
    final List<Mood> allMoods = prefRepository.getMoods(PrefKeys.allMoods);
    emit(state.copyWith(moods: moods, allMoods: allMoods));
  }

  void setState(HomeState newState) => emit(newState);

  void toggleSelectEmoji(Emoji emoji) {
    final selectedEmoji = emoji.copyWith(image: emoji.isActive ? emoji.inactiveImage : emoji.activeImage);
    final List<Emoji> emojis = state.emojis.map((e) => e == emoji ? selectedEmoji : e.copyWith(image: e.inactiveImage)).toList();
    emit(state.copyWith(emojis: emojis, selectedEmoji: selectedEmoji));
  }

  void setSelectDay(DateTime selectedDay) {
    emit(state.copyWith(selectedDay: selectedDay));
    initial();
  } 

  void addMood({required String note}) {
    final dateMoodKey = StringUtils.getMoodKey(date: state.selectedDay);
    final List<Mood> moods = prefRepository.getMoods(dateMoodKey);
    final newMood = Mood(emoji: state.selectedEmoji!, note: note, date: DatetimeUtils.isToday(state.selectedDay, DateTime.now()) ? DateTime.now() : state.selectedDay);
    moods.insert(0, newMood);
    prefRepository.setMoods(dateMoodKey, moods);

    final List<Emoji> emojis = [Emoji.terrible(status: false), Emoji.bad(status: false), Emoji.neutral(status: false), Emoji.happy(status: false), Emoji.awesome(status: false)];
    final allMoods = state.allMoods;
    allMoods.insert(0, newMood);
    prefRepository.setMoods(PrefKeys.allMoods, allMoods);
    emit(state.copyWith(emojis: emojis, moods: [...moods], allMoods: [...allMoods], showLogMood: false, selectedEmoji: null));
  }
}