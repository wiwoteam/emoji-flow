import 'package:flutter/material.dart';
import 'package:mid_journal/src/constants/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final bool? fitWithContent;
  final bool? isEnable;
  final double? height;
  final VoidCallback? onPressed;

  const PrimaryButton({
    super.key,
    required this.text,
    this.textStyle,
    this.fitWithContent,
    this.isEnable,
    this.height,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    bool fitWithContent = this.fitWithContent ?? false;
    bool isEnable = this.isEnable ?? true;
    double height = this.height ?? 56;
    final textStyle = this.textStyle ??
      const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      );

    return Container(
      width: fitWithContent ? null : double.infinity,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: isEnable ? AppColors.mainColor : const Color.fromARGB(255, 235, 212, 161),
      ),
      child: ElevatedButton(
        onPressed: isEnable ? onPressed : () {},
        style: const ButtonStyle(
          padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16)),
          backgroundColor: WidgetStatePropertyAll(Colors.transparent),
          shadowColor: WidgetStatePropertyAll(Colors.transparent),
        ),
        child: Center(
          widthFactor: fitWithContent ? 1 : null,
          child: Text(
            text,
            style: textStyle,
          ),
        )),
    );
  }
}