import 'package:flutter/material.dart';
import 'package:meetingmate/utils/color.dart';
class ToolbarWidget extends StatelessWidget {
  const ToolbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Text('4 görev var',style: TextStyle(color: AppColors.secondwhite,fontSize: 15),),
        ),
        Tooltip(message: 'Tüm görevler',child: Text('All',style: TextStyle(color: AppColors.neongreen,fontSize: 15),),),
        SizedBox(width: 30,),
        Tooltip(message: 'aktif',child: Text('Active',style: TextStyle(color: AppColors.neongreen,fontSize: 15),),),
        SizedBox(width: 30,),
        Tooltip(message: 'Tamamlanmış',child: Text('completed',style: TextStyle(color: AppColors.neongreen,fontSize: 15),),),

      ],
    );
  }
}
