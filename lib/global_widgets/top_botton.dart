import 'package:flutter/material.dart';
import 'package:notepad_app/utils/app_colors.dart';

class TopBotton extends StatelessWidget {
  final IconData icon;
  const TopBotton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
    padding: EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: Colors.white24,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Icon(icon,color: AppColors.whiteColor,size: 35,));
  }
}