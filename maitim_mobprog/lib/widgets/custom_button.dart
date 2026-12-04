import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';

// Reusable button. buttonType: 'elevated' (default), 'outlined' or 'text'.
class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
    this.backgroundColor,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final Color? backgroundColor; // only used by the elevated button
  final VoidCallback? onPressed;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final String type = widget.buttonType.toLowerCase();

    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    final Widget label = CustomText(
      text: widget.buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: widget.fontColor,
    );

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: widget.outlineColor),
        ),
        child: label,
      );
    } else if (type == 'text') {
      return TextButton(
        onPressed: widget.onPressed,
        style: TextButton.styleFrom(padding: padding, shape: shape),
        child: label,
      );
    } else {
      return ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          padding: padding,
          shape: shape,
          backgroundColor: widget.backgroundColor,
        ),
        child: label,
      );
    }
  }
}