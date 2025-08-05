import 'package:flutter/material.dart';
import 'package:meetingmate/lib/Details/appBar.dart';
import 'package:meetingmate/lib/utils/color.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  const CustomAppBar({super.key, required this.title,this.actions,this.leading,this.automaticallyImplyLeading = true,});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: AppFonts.Firstfont(color: AppColors.secondwhite),
      ),
      backgroundColor: AppColors.darkpurple,
      elevation: 4,
      centerTitle: true,
      actions: actions,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}