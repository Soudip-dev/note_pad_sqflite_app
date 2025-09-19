import 'package:flutter/material.dart';
import 'package:notepad_app/global_widgets/top_botton.dart';
import 'package:notepad_app/utils/app_colors.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController detailsController = TextEditingController();
  FocusNode titleFocus = FocusNode();
  FocusNode detailsFocus = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: double.infinity,
        width: double.infinity,
        color: AppColors.bgColor,
        child: Column(children: [
           SizedBox(height: 20,),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
       InkWell(
              onTap: (){
                Navigator.pop(context);
              },
              child: TopBotton(icon: Icons.arrow_back_ios_new,)),
  InkWell(
    onTap: (){
      
    },
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(10),
        
      ),
      child: Text("Save",style: TextStyle(color: AppColors.whiteColor,fontSize: 25,fontWeight: FontWeight.bold),)),
  ),
  
  
],),
          SizedBox(height: 20,), 
         

TextField(
  controller: titleController,
  focusNode: titleFocus,
  onSubmitted: (value){
    titleFocus.unfocus();
    detailsFocus.requestFocus();
  },
  onChanged: (value) {
    
  },

  
  
  maxLines: 1,
  cursorColor: AppColors.whiteColor,
  cursorHeight: 50,
  style: TextStyle(color: AppColors.whiteColor,fontSize: 35,fontWeight: FontWeight.bold),
  decoration: InputDecoration(
    
    hintText: "Title",
    hintStyle: TextStyle(color: AppColors.whiteColor,fontSize: 35,fontWeight: FontWeight.w400),
    border: InputBorder.none,)
  ),

  TextField(
    controller: detailsController,
    
    keyboardType: TextInputType.multiline,
    maxLines: 10,
  cursorColor: AppColors.whiteColor,
  cursorHeight: 25,
  style: TextStyle(color: AppColors.whiteColor,fontSize: 20,fontWeight: FontWeight.w400),
  decoration: InputDecoration(
    
    hintText: "Type Something...",
    hintStyle: TextStyle(color: AppColors.whiteColor,fontSize: 20,fontWeight: FontWeight.w400),
    border: InputBorder.none,)
  ),




        ],),
      )),
    );
  }
}