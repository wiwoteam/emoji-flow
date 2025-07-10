// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$HomeStateCWProxy {
  HomeState status(AppStatus status);

  HomeState moods(List<Mood> moods);

  HomeState allMoods(List<Mood> allMoods);

  HomeState selectedEmoji(Emoji? selectedEmoji);

  HomeState emojis(List<Emoji> emojis);

  HomeState selectedDay(DateTime selectedDay);

  HomeState showLogMood(bool showLogMood);

  HomeState countWord(int countWord);

  HomeState calendarFormat(CalendarFormat calendarFormat);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HomeState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HomeState(...).copyWith(id: 12, name: "My name")
  /// ````
  HomeState call({
    AppStatus status,
    List<Mood> moods,
    List<Mood> allMoods,
    Emoji? selectedEmoji,
    List<Emoji> emojis,
    DateTime selectedDay,
    bool showLogMood,
    int countWord,
    CalendarFormat calendarFormat,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfHomeState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfHomeState.copyWith.fieldName(...)`
class _$HomeStateCWProxyImpl implements _$HomeStateCWProxy {
  const _$HomeStateCWProxyImpl(this._value);

  final HomeState _value;

  @override
  HomeState status(AppStatus status) => this(status: status);

  @override
  HomeState moods(List<Mood> moods) => this(moods: moods);

  @override
  HomeState allMoods(List<Mood> allMoods) => this(allMoods: allMoods);

  @override
  HomeState selectedEmoji(Emoji? selectedEmoji) =>
      this(selectedEmoji: selectedEmoji);

  @override
  HomeState emojis(List<Emoji> emojis) => this(emojis: emojis);

  @override
  HomeState selectedDay(DateTime selectedDay) => this(selectedDay: selectedDay);

  @override
  HomeState showLogMood(bool showLogMood) => this(showLogMood: showLogMood);

  @override
  HomeState countWord(int countWord) => this(countWord: countWord);

  @override
  HomeState calendarFormat(CalendarFormat calendarFormat) =>
      this(calendarFormat: calendarFormat);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HomeState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HomeState(...).copyWith(id: 12, name: "My name")
  /// ````
  HomeState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? moods = const $CopyWithPlaceholder(),
    Object? allMoods = const $CopyWithPlaceholder(),
    Object? selectedEmoji = const $CopyWithPlaceholder(),
    Object? emojis = const $CopyWithPlaceholder(),
    Object? selectedDay = const $CopyWithPlaceholder(),
    Object? showLogMood = const $CopyWithPlaceholder(),
    Object? countWord = const $CopyWithPlaceholder(),
    Object? calendarFormat = const $CopyWithPlaceholder(),
  }) {
    return HomeState(
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as AppStatus,
      moods: moods == const $CopyWithPlaceholder()
          ? _value.moods
          // ignore: cast_nullable_to_non_nullable
          : moods as List<Mood>,
      allMoods: allMoods == const $CopyWithPlaceholder()
          ? _value.allMoods
          // ignore: cast_nullable_to_non_nullable
          : allMoods as List<Mood>,
      selectedEmoji: selectedEmoji == const $CopyWithPlaceholder()
          ? _value.selectedEmoji
          // ignore: cast_nullable_to_non_nullable
          : selectedEmoji as Emoji?,
      emojis: emojis == const $CopyWithPlaceholder()
          ? _value.emojis
          // ignore: cast_nullable_to_non_nullable
          : emojis as List<Emoji>,
      selectedDay: selectedDay == const $CopyWithPlaceholder()
          ? _value.selectedDay
          // ignore: cast_nullable_to_non_nullable
          : selectedDay as DateTime,
      showLogMood: showLogMood == const $CopyWithPlaceholder()
          ? _value.showLogMood
          // ignore: cast_nullable_to_non_nullable
          : showLogMood as bool,
      countWord: countWord == const $CopyWithPlaceholder()
          ? _value.countWord
          // ignore: cast_nullable_to_non_nullable
          : countWord as int,
      calendarFormat: calendarFormat == const $CopyWithPlaceholder()
          ? _value.calendarFormat
          // ignore: cast_nullable_to_non_nullable
          : calendarFormat as CalendarFormat,
    );
  }
}

extension $HomeStateCopyWith on HomeState {
  /// Returns a callable class that can be used as follows: `instanceOfHomeState.copyWith(...)` or like so:`instanceOfHomeState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$HomeStateCWProxy get copyWith => _$HomeStateCWProxyImpl(this);

  /// Copies the object with the specific fields set to `null`. If you pass `false` as a parameter, nothing will be done and it will be ignored. Don't do it. Prefer `copyWith(field: null)` or `HomeState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HomeState(...).copyWithNull(firstField: true, secondField: true)
  /// ````
  HomeState copyWithNull({
    bool selectedEmoji = false,
  }) {
    return HomeState(
      status: status,
      moods: moods,
      allMoods: allMoods,
      selectedEmoji: selectedEmoji == true ? null : this.selectedEmoji,
      emojis: emojis,
      selectedDay: selectedDay,
      showLogMood: showLogMood,
      countWord: countWord,
      calendarFormat: calendarFormat,
    );
  }
}
