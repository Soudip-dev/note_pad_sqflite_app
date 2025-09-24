import 'package:flutter/material.dart';
import 'package:notepad_app/global_widgets/top_botton.dart';
import 'package:notepad_app/page_route/page_route.dart';
import 'package:notepad_app/sqlflite_database/db_handler.dart';

import 'package:notepad_app/utils/app_colors.dart';

class NoteDetailsPage extends StatefulWidget {
  const NoteDetailsPage({super.key});

  @override
  State<NoteDetailsPage> createState() => _NoteDetailsPageState();
}

class _NoteDetailsPageState extends State<NoteDetailsPage> {
  DBHelper ? dbHelpe;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: double.infinity,
        width: double.infinity,
        color: AppColors.bgColor,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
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
            InkWell(
              onTap: ()async{
                
                print("id: ${(ModalRoute.of(context)!.settings.arguments as Map)['id']}");
                  
                  Navigator.pushNamed(context, AllPageRoute.addNotePage,arguments: {
                    'id': (ModalRoute.of(context)!.settings.arguments as Map)['id'],
                    'title': (ModalRoute.of(context)!.settings.arguments as Map)['title'],
                    'discription': (ModalRoute.of(context)!.settings.arguments as Map)['discription'],
                    
                    'isSelect': (ModalRoute.of(context)!.settings.arguments as Map)['isSelect'],
                     
                    

                  });

              },
              child: TopBotton(icon: Icons.note_add_sharp,)),
          ],),
            SizedBox(height: 20,),
            Text((ModalRoute.of(context)!.settings.arguments as Map)['title'] ,style: TextStyle(color: AppColors.whiteColor,fontSize: 35,fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Row(children: [
              Text((ModalRoute.of(context)!.settings.arguments as Map)['time'] ,style: TextStyle(color: AppColors.whiteColor,fontSize: 15,),),
              SizedBox(width: 10,),
               (ModalRoute.of(context)!.settings.arguments as Map)['isSelect'] == 1 ? Icon(Icons.star,color: Colors.red,size: 18,) : Icon(Icons.star_border,color: AppColors.whiteColor,size: 18,),
            ],),
            SizedBox(height: 20,),
            Text((ModalRoute.of(context)!.settings.arguments as Map)['discription'],style: TextStyle(color: AppColors.whiteColor,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.justify,),
            
          ],),
        ),
      ),),
    );
  }
}