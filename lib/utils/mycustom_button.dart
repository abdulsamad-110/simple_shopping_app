import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_app/utils/app_colors.dart';

import '../utils/text_style.dart';

class MycustomButton extends StatelessWidget {
  final String title;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final double? borderRadius;
  final bool? isLoader;
  final void Function()? onPressed;
  final TextStyle? titleTextStyle;
  final bool hasBorder;
  final Color? borderColor;
  final List<BoxShadow>? boxShadow;
  final IconData? leadingIcon;
  final Color? leadingIconColor;

  const MycustomButton({
    Key? key,
    required this.title,
    this.width,
    this.height,
    this.backgroundColor,
    this.borderRadius,
    this.titleTextStyle,
    this.hasBorder = false,
    this.borderColor,
    this.boxShadow,
    required this.onPressed,
    this.isLoader = false,
    this.leadingIcon,
    this.leadingIconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textColor = titleTextStyle?.color ?? Colors.white;

    return SizedBox(
      width: width, // Let Expanded handle it if null
      height: height ?? 52.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor ?? AppColors.redColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
            side:
                hasBorder
                    ? BorderSide(color: borderColor ?? AppColors.whiteColor)
                    : BorderSide.none,
          ),
        ),
        child:
            isLoader == true
                ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                : FittedBox(
                  // ✅ prevent text overflow
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leadingIcon != null) ...[
                        Icon(
                          leadingIcon,
                          color: leadingIconColor ?? textColor,
                          size: 18,
                        ),
                        SizedBox(width: 6.w),
                      ],
                      Text(
                        title,
                        style: titleTextStyle ?? AppTextStyles.popBoldbt14,
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
