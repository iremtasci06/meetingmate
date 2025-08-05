import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/Details/appBar.dart';
import 'package:meetingmate/utils/color.dart';

class ExtendPage extends StatefulWidget {
  const ExtendPage({super.key});

  @override
  State<ExtendPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<ExtendPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Dışa Aktar'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: 700,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
