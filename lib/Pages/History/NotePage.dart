import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Note Details'),
      body:SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: 700,
                ),
              child: Column(
                children: [
                  SizedBox(height: 10,),
                  Text('İşte Bütün Detaylar',style: TextStyle(color: AppColors.secondwhite),),
                  SizedBox(height: 10,),
                ],
              ),
            ),
          )
      ),
    );
  }
}
