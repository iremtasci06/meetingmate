import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';

class ExtendPage extends StatelessWidget {
  const ExtendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Dışa Aktar'),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
           children: [
             SizedBox(height: 20,),
             Text('TODOS',style: TextStyle(color: AppColors.orange,fontSize: 40,fontWeight: FontWeight.w300,),textAlign: TextAlign.center,),
             TextField(
               decoration: InputDecoration(
                   border:OutlineInputBorder(borderSide: BorderSide(color: AppColors.secondwhite,width: 2),),
                   labelText: 'Ekleyebilirsiniz:',
                   labelStyle: TextStyle(color: AppColors.secondwhite),
                   filled: true,
                   fillColor:AppColors.darkpurple,
               ),
             ),
             SizedBox(height: 20,),
           ],
        ),
      ),
    );
  }
}
