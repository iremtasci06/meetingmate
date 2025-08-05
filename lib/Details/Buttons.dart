import 'package:flutter/material.dart';

// 1. Düz Elevated Button
class RegisterButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color backgroundColor;
  final Color foregroundColor;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;  // TextStyle parametresi eklendi

  const RegisterButton({
    super.key,
    required this.onPressed,
    this.text = "Kayıt Ol",
    this.backgroundColor = const Color(0xFFFFB200),
    this.foregroundColor = Colors.white,
    this.width,
    this.padding,
    this.margin,
    this.textStyle, // TextStyle parametresi
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: ElevatedButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: textStyle ?? TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: foregroundColor), // TextStyle burada kullanılıyor
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
          ),
        ),
      ),
    );
  }
}

// 2. İkonlu Elevated Button
class CustomElevatedButtonWithIcon extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;  // TextStyle parametresi eklendi

  const CustomElevatedButtonWithIcon({
    super.key,
    required this.onPressed,
    this.text = "Kayıt Ol",
    this.backgroundColor = const Color(0xFFFFB200),
    this.foregroundColor = Colors.white,
    this.icon = Icons.add,
    this.width,
    this.padding,
    this.margin,
    this.textStyle, // TextStyle parametresi
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, color: foregroundColor),
          label: Text(
            text,
            style: textStyle ?? TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: foregroundColor), // TextStyle burada kullanılıyor
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
          ),
        ),
      ),
    );
  }
}

// 3. Outlined Button
class CustomOutlinedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color borderColor;
  final Color textColor;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;  // TextStyle parametresi eklendi

  const CustomOutlinedButton({
    super.key,
    required this.onPressed,
    this.text = "Kayıt Ol",
    this.borderColor = const Color(0xFFFFB200),
    this.textColor = const Color(0xFFFFB200),
    this.width,
    this.padding,
    this.margin,
    this.textStyle, // TextStyle parametresi
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: OutlinedButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: textStyle ?? TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor), // TextStyle burada kullanılıyor
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: BorderSide(width: 2, color: borderColor),
          ),
        ),
      ),
    );
  }
}

class CustomOutlinedIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final IconData icon;
  final Color borderColor;
  final Color textColor;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;
  final double iconSize;
  final MainAxisAlignment alignment;

  const CustomOutlinedIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.text = "Kayıt Ol",
    this.borderColor = const Color(0xFFFFB200),
    this.textColor = const Color(0xFFFFB200),
    this.width,
    this.padding,
    this.margin,
    this.textStyle,
    this.iconSize = 20,
    this.alignment = MainAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: BorderSide(width: 2, color: borderColor),
          ),
          child: Row(
            mainAxisAlignment: alignment,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: iconSize, color: textColor),
              const SizedBox(width: 8),
              Text(
                text,
                style: textStyle ??
                    TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: textColor,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 4. TextButton
class CustomTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color textColor;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;  // TextStyle parametresi eklendi

  const CustomTextButton({
    super.key,
    required this.onPressed,
    this.text = "Şifremi Unuttum",
    this.textColor = const Color(0xFFFFB200),
    this.width,
    this.padding,
    this.margin,
    this.textStyle, // TextStyle parametresi
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: textStyle ?? TextStyle(color: textColor, fontSize: 18), // TextStyle burada kullanılıyor
          ),
        ),
      ),
    );
  }
}

// 5. Icon + TextButton
class CustomTextButtonWithIcon extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final IconData icon;
  final Color color;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;  // TextStyle parametresi eklendi

  const CustomTextButtonWithIcon({
    super.key,
    required this.onPressed,
    this.text = "Şifremi Unuttum",
    this.icon = Icons.add,
    this.color = const Color(0xFFFFB200),
    this.width,
    this.padding,
    this.margin,
    this.textStyle, // TextStyle parametresi
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: width,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: TextButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, color: color),
          label: Text(
            text,
            style: textStyle ?? TextStyle(color: color, fontSize: 18), // TextStyle burada kullanılıyor
          ),
        ),
      ),
    );
  }
}