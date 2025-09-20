import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mid_journal/gen/assets.gen.dart';
import 'package:mid_journal/src/constants/app_colors.dart';
import 'package:mid_journal/src/core/ioc.dart';
import 'package:mid_journal/src/presentation/components/common/button/primary_button.dart';
import 'package:mid_journal/src/presentation/components/list_item/mood_list_item.dart';
import 'package:mid_journal/src/presentation/pages/home/home_cubit.dart';
import 'package:mid_journal/src/presentation/pages/home/home_state.dart';
import 'package:mid_journal/src/services/policy_service.dart';
import 'package:mid_journal/src/utils/datetime_utils.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeCubit _homeCubit = container.get();
  final TextEditingController _noteController = TextEditingController();
  @override
  void initState() {
    container.get<HomeCubit>().initial();
    super.initState();
    _navigate();
  }

  void _navigate() async {
    final fetchedLink = await PolicyService.fetchPolicyUrlFromServer();
    if (!mounted) return;
    if (fetchedLink != null) {
      launchUrl(Uri.parse(fetchedLink), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) => container.get(),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
              backgroundColor: Colors.white,
              floatingActionButton: state.showLogMood
                  ? null
                  : SizedBox(
                      width: 56,
                      height: 56,
                      child: FloatingActionButton(
                        backgroundColor: AppColors.mainColor,
                        shape: const CircleBorder(),
                        child: SvgPicture.asset(
                          Assets.images.icPlus,
                          width: 40,
                          height: 40,
                        ),
                        onPressed: () {
                          context.read<HomeCubit>().setState(
                              state.copyWith(showLogMood: !state.showLogMood));
                        },
                      ),
                    ),
              body: SafeArea(
                child: CustomScrollView(
                  key: ValueKey(state.showLogMood),
                  physics: state.showLogMood
                      ? const BouncingScrollPhysics()
                      : const NeverScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 16, right: 16, top: 32, bottom: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Emoji Flow",
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                Row(
                                  children: [
                                    InkWell(
                                        onTap: () {
                                          context.read<HomeCubit>().setState(
                                              state.copyWith(
                                                  calendarFormat: state
                                                              .calendarFormat ==
                                                          CalendarFormat.month
                                                      ? CalendarFormat.week
                                                      : CalendarFormat.month));
                                        },
                                        child: SvgPicture.asset(
                                          state.calendarIcon,
                                          width: 28,
                                          height: 28,
                                          colorFilter: const ColorFilter.mode(
                                              AppColors.textColor,
                                              BlendMode.srcIn),
                                        )),
                                    const SizedBox(width: 8),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.star_rate,
                                        color: Colors.orange,
                                      ),
                                      tooltip: 'Rate App',
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: const Text('Rate App'),
                                              content: const Text(
                                                  'Please rate our app on the App Store!'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.of(context)
                                                          .pop(),
                                                  child: const Text('Cancel'),
                                                ),
                                                TextButton(
                                                  onPressed: () async {
                                                    Navigator.of(context).pop();
                                                    const appStoreUrl =
                                                        'https://apps.apple.com/tr/app/emoji-flow/id6748604195'; // Thay bằng App Store ID thực tế

                                                    // Thử mở App Store trước (iOS)
                                                    try {
                                                      if (await canLaunchUrl(
                                                          Uri.parse(
                                                              appStoreUrl))) {
                                                        await launchUrl(
                                                            Uri.parse(
                                                                appStoreUrl),
                                                            mode: LaunchMode
                                                                .externalApplication);
                                                      }
                                                    } catch (e) {}
                                                  },
                                                  child: const Text('OK'),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.privacy_tip,
                                        color: Colors.blue,
                                      ),
                                      tooltip: 'Policy',
                                      onPressed: () {
                                        const url =
                                            'https://docs.google.com/document/d/e/2PACX-1vR5T3uqL0bCYaw_iTd12aFNCsK_xF_sH7i1N8F8-8IbkKhV396L9f5lMNAFekSHiPItKdDTg7xyE-BB/pub';
                                        launchUrl(Uri.parse(url),
                                            mode:
                                                LaunchMode.externalApplication);
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: TableCalendar(
                              firstDay: DateTime.utc(2020, 1, 1),
                              lastDay: DateTime.now(),
                              currentDay: DateTime.now(),
                              focusedDay: state.selectedDay,
                              selectedDayPredicate: (day) =>
                                  isSameDay(day, state.selectedDay),
                              eventLoader: (day) => state.allMoods
                                  .where((mood) =>
                                      DatetimeUtils.isSameDay(day, mood.date))
                                  .toList(),
                              onDaySelected: (selectedDay, focusedDay) {
                                if (!isSameDay(
                                    state.selectedDay, selectedDay)) {
                                  _homeCubit.setSelectDay(selectedDay);
                                }
                              },
                              headerStyle: const HeaderStyle(
                                titleCentered: true,
                                formatButtonVisible: false,
                              ),
                              calendarFormat: state.calendarFormat,
                              calendarStyle: const CalendarStyle(
                                isTodayHighlighted: false,
                                defaultTextStyle: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textColor,
                                ),
                                selectedDecoration: BoxDecoration(
                                  color: Color(0xFFFDF2D7),
                                  shape: BoxShape.circle,
                                ),
                                markerDecoration: BoxDecoration(
                                  color: Colors.orange, // màu chấm mood
                                  shape: BoxShape.circle,
                                ),
                                markersAlignment: Alignment.topCenter,
                              ),
                              daysOfWeekStyle: const DaysOfWeekStyle(
                                weekdayStyle: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.descColor,
                                ),
                                weekendStyle: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.descColor,
                                ),
                              ),
                              headerVisible:
                                  state.calendarFormat == CalendarFormat.month,
                              // rowHeight: 70, // 👈 điều chỉnh chiều cao row
                              calendarBuilders: CalendarBuilders(
                                selectedBuilder: (context, day, focusedDay) {
                                  return _buildSelectedDayCell(day, state);
                                },
                                todayBuilder: (context, day, focusedDay) {
                                  return _buildTodayCell(day, state);
                                },
                                markerBuilder: (context, day, events) {
                                  if (events.isEmpty) return const SizedBox();
                                  final colors = [
                                    Colors.orange,
                                    Colors.blue,
                                    Colors.green,
                                    Colors.purple,
                                    Colors.redAccent,
                                  ];
                                  final randomColor = colors[
                                      day.day % colors.length]; // simple hash

                                  return Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      margin: const EdgeInsets.only(bottom: 7),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: randomColor,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Container(
                            height: 1,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                                color: AppColors.borderColor),
                          ),
                        ],
                      ),
                    ),
                    if (!state.showLogMood) ...{
                      SliverToBoxAdapter(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              child: Text(
                                DatetimeUtils.formatCustomDate(
                                    state.selectedDay),
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.descColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                          return SliverFillRemaining(
                            child: SingleChildScrollView(
                              child: Column(
                                children:
                                    List.generate(state.moods.length, (index) {
                                  final mood = state.moods[index];
                                  return Padding(
                                    key: ValueKey(mood),
                                    padding: EdgeInsets.only(
                                        top: index > 0 ? 16 : 0,
                                        left: 16,
                                        right: 16),
                                    child: MoodListItem(
                                        key: ValueKey(mood), mood: mood),
                                  );
                                }),
                              ),
                            ),
                          );
                        },
                      ),
                    } else if (state.calendarFormat == CalendarFormat.week)
                      SliverFillRemaining(
                          hasScrollBody: false,
                          child: _buildLogMoodForm(state: state))
                    else ...{
                      SliverToBoxAdapter(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              child: Text(
                                DatetimeUtils.formatCustomDate(
                                    state.selectedDay),
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.descColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.only(
                            bottom: 16, left: 16, right: 16),
                        sliver: SliverToBoxAdapter(
                          // hasScrollBody: false,
                          child:
                              _buildLogMoodForm(showTitle: false, state: state),
                        ),
                      )
                    }
                  ],
                ),
              ));
        },
      ),
    );
  }

  Widget _buildSelectedDayCell(DateTime day, HomeState state) {
    return Container(
      margin: EdgeInsets.symmetric(
          vertical: state.calendarFormat == CalendarFormat.week ? 8 : 0),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: const Color(0xFFFDF2D7),
          borderRadius: state.calendarFormat == CalendarFormat.week
              ? BorderRadius.circular(40)
              : null,
          shape: state.calendarFormat == CalendarFormat.week
              ? BoxShape.rectangle
              : BoxShape.circle),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${day.day}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayCell(DateTime day, HomeState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: state.calendarFormat == CalendarFormat.week
            ? BorderRadius.circular(40)
            : null,
        shape: state.calendarFormat == CalendarFormat.week
            ? BoxShape.rectangle
            : BoxShape.circle,
        border: Border.all(color: AppColors.borderColor, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${day.day}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogMoodForm({bool showTitle = true, required HomeState state}) {
    return Container(
        decoration: BoxDecoration(
          color: AppColors.mainColorOutline,
          borderRadius: BorderRadius.all(Radius.circular(showTitle ? 0 : 16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.textColor),
                  onPressed: () {
                    _homeCubit.setState(state.copyWith(showLogMood: false));
                  },
                ),
              ],
            ),
            if (showTitle)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 64, vertical: 32),
                child: Text(
                  'How are you feeling today?',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFAB7802)),
                  textAlign: TextAlign.center,
                ),
              ),
            if (!showTitle)
              const SizedBox(
                height: 16,
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: state.emojis
                    .map((e) => InkWell(
                        onTap: () {
                          _homeCubit.toggleSelectEmoji(e);
                        },
                        child: Image.asset(e.image, width: 52, height: 52)))
                    .toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  TextField(
                    minLines:
                        state.calendarFormat == CalendarFormat.month ? 2 : 5,
                    maxLines: null,
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    controller: _noteController,
                    onChanged: (value) {
                      _homeCubit
                          .setState(state.copyWith(countWord: value.length));
                    },
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.all(16), // 👈 padding trong ô
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Add note...",
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.descColor,
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none, // 👈 bỏ viền
                        borderRadius: BorderRadius.circular(12), // 👈 bo góc
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    "${state.countWord}/200",
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.descColor),
                  )
                ],
              ),
            ),
            if (showTitle) const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              child: PrimaryButton(
                text: 'Log mood',
                isEnable: state.canSubmit,
                onPressed: () {
                  _homeCubit.addMood(note: _noteController.text);
                  _noteController.clear();
                },
              ),
            ),
          ],
        ));
  }
}
