import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mid_journal/src/constants/app_colors.dart';
import 'package:mid_journal/src/models/entities/mood.dart';

class MoodListItem extends StatelessWidget {
  final Mood mood;
  const MoodListItem({
    super.key,
    required this.mood,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: mood.getMoodBgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(mood.emoji.image, width: 48, height: 48,),
          const SizedBox(width: 16,),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(DateFormat.Hm().format(mood.date), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.descColor)),
                const SizedBox(height: 4,),
                Text(mood.emoji.emojiName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textColor),),
                const SizedBox(height: 4,),
                Text(mood.note, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.descColor), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          )
        ],
      ),
    );
  }
}