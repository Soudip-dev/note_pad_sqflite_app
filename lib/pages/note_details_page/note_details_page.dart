import 'package:flutter/material.dart';
import 'package:notepad_app/global_widgets/top_botton.dart';

import 'package:notepad_app/utils/app_colors.dart';

class NoteDetailsPage extends StatefulWidget {
  const NoteDetailsPage({super.key});

  @override
  State<NoteDetailsPage> createState() => _NoteDetailsPageState();
}

class _NoteDetailsPageState extends State<NoteDetailsPage> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: double.infinity,
        width: double.infinity,
        color: AppColors.bgColor,
        child: SingleChildScrollView(
          child: Column(children: [
            SizedBox(height: 15,),
            Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            
            // ////////////////////////////////////////////
            InkWell(
              onTap: (){
                Navigator.pop(context);
              },
              child: TopBotton(icon: Icons.arrow_back_ios_new,)),
            TopBotton(icon: Icons.note_add_sharp,),
          ],),
            SizedBox(height: 20,),
            Text((ModalRoute.of(context)!.settings.arguments as Map)["containt"] ,style: TextStyle(color: AppColors.whiteColor,fontSize: 35,fontWeight: FontWeight.bold),),
            SizedBox(height: 20,),
            Row(children: [
              Text((ModalRoute.of(context)!.settings.arguments as Map)["time"] ,style: TextStyle(color: AppColors.whiteColor,fontSize: 15,),),
              SizedBox(width: 10,),
               (ModalRoute.of(context)!.settings.arguments as Map)["isSelect"] ? Icon(Icons.star,color: Colors.red,size: 18,) : Icon(Icons.star_border,color: AppColors.whiteColor,size: 18,),
            ],),
            SizedBox(height: 20,),
            Text((ModalRoute.of(context)!.settings.arguments as Map)["details"],style: TextStyle(color: AppColors.whiteColor,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.justify,),
            
          ],),
        ),
      ),),
    );
  }
}