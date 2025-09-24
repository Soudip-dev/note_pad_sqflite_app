import 'package:flutter/material.dart';
import 'package:notepad_app/global_widgets/top_botton.dart';
import 'package:notepad_app/page_route/page_route.dart';
import 'package:notepad_app/sqlflite_database/db_handler.dart';
import 'package:notepad_app/utils/app_colors.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  DBHelper ? dbHelpe;
  TextEditingController titleController = TextEditingController();
  TextEditingController detailsController = TextEditingController();
  int isSelect = 0;
 
 

  @override
  Widget build(BuildContext context) {

    var args =ModalRoute.of(context)!.settings.arguments as Map;
titleController.text = args['title'] ;
         detailsController.text = args['discription'] ;
         isSelect = args['isSelect'] ;
    
  





       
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
    onTap: ()async{
      
      // print("id from Save btn: ${(ModalRoute.of(context)!.settings.arguments as Map)['id']}");
      dbHelpe = DBHelper.instance;
      dbHelpe!.initDB();
         
// print("From insert");

      // 
      if( args['id'] != null
       
       ){

        print("From update");
        await dbHelpe!.updateNote(
          id: args['id'],
          title: titleController.text,
          desc: detailsController.text,
          isSelected: isSelect
          // isSelected: isToggle(),
          );
        
        titleController.clear();
        detailsController.clear();
        Navigator.pushNamed(context, AllPageRoute.noteCardListPage);
         
      
      }else{
        print("from insert");
        await dbHelpe!.insertNote(
          title: titleController.text ,
           desc: detailsController.text,
           isSelect: isSelect == 1 ? true : false,
           );
      titleController.clear();
      detailsController.clear();
     
      Navigator.pushNamed(context, AllPageRoute.noteCardListPage);

         
        
         
        

        

      }
      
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
  controller: titleController ,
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
    onChanged: (value) {
     
    },
    
    keyboardType: TextInputType.multiline,
    maxLines: 4,
  cursorColor: AppColors.whiteColor,
  cursorHeight: 25,
  style: TextStyle(color: AppColors.whiteColor,fontSize: 20,fontWeight: FontWeight.w400),
  decoration: InputDecoration(
    
    hintText: "Type Something...",
    
    hintStyle: TextStyle(color: AppColors.whiteColor,fontSize: 20,fontWeight: FontWeight.w400),
    border: InputBorder.none,)
  ),

SizedBox(height: 20,),
Row(children: [
  StatefulBuilder(
  builder: (context, ss) {
    return Checkbox(value: isSelect == 1 ? true : false, onChanged: (value){
      
     if(isSelect == 0){
        isSelect = 1;
      }else if(isSelect == 1){
        isSelect = 0;
      }
     ss(() {
       
     });
    
    });
  }
),
Text("Favarite",style: TextStyle(color: AppColors.whiteColor,fontSize: 15,fontWeight: FontWeight.bold), )
],)


// Container(
//   height: 50,
//   width: double.infinity,
//   color: Colors.red,
//   child: ElevatedButton(onPressed: (){
//     // print("Ami>>>>>>>");
//     // print("title: ${titleController.text}");
//     print("title2: ${(ModalRoute.of(context)!.settings.arguments as Map)["discription"]}");
//   }, child: Text("Check")),
// )
// Text("Title: ${(ModalRoute.of(context)!.settings.arguments as Map)['title']}" ,style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),) ,
// Text("Discription: ${(ModalRoute.of(context)!.settings.arguments as Map)['discription']}",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),
// Text("Id: ${(ModalRoute.of(context)!.settings.arguments as Map)['id']}",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),

        ],),
      )),
    );
  }
}