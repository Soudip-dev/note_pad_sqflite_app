import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:notepad_app/global_widgets/top_botton.dart';
import 'package:notepad_app/page_route/page_route.dart';
import 'package:notepad_app/pages/note_card_list_page/data/page_data.dart';
import 'package:notepad_app/sqlflite_database/db_handler.dart';
import 'package:notepad_app/utils/app_colors.dart';

class NoteCardListPage extends StatefulWidget {
  const NoteCardListPage({super.key});

  @override
  State<NoteCardListPage> createState() => _NoteCardListPageState();
}

class _NoteCardListPageState extends State<NoteCardListPage> {
    final List<Color> colors = [
    AppColors.noteCardColor1,
    AppColors.noteCardColor2,
    AppColors.noteCardColor3,
    AppColors.noteCardColor4,
    AppColors.noteCardColor5,
    AppColors.noteCardColor6,
  ];

  Color rendomColor() {
    return colors[Random().nextInt(colors.length)];
  }
  
  
  void toggleSelection(int id) {
    print("id: $id");
    setState(() {
      final index = allNotes.indexWhere((element) => element[DBHelper.columnNoteId] == id);
      allNotes[index][DBHelper.columnNoteIsSelect] = !allNotes[index][DBHelper.columnNoteIsSelect];
      
    });
  }
DBHelper ? dbHelpe;
List <Map<String, dynamic>> allNotes = [
  ];
   

   @override
  void initState() {
    // TODO: implement initState
      super.initState();
    dbHelpe = DBHelper.instance;
    dbHelpe!.initDB();
    getData();
    print("init Called>>>>>>>>>>>>>>>>>>>>>>>>>>.");
  }

  getData() async{
  allNotes= await  dbHelpe!.fetchAllNotes();
  print("All Notes: $allNotes");
  setState(() {
    
  });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.pushNamed(context, AllPageRoute.addNotePage,arguments: {
          "id": null,
          "title": "",
          "discription": "",
          "isSelect": 0,
          
        });
      },
      backgroundColor: AppColors.blackColor,shape: CircleBorder(),
      child: Icon(Icons.add,color: AppColors.whiteColor,size: 35,),
      ),
      body: SafeArea(child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: double.infinity,
        width: double.infinity,
        color: AppColors.bgColor,
        child: Column(children: [
          SizedBox(height: 10,),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
  Text("Notes",style: TextStyle(color: AppColors.whiteColor,fontSize: 35,fontWeight: FontWeight.bold),),
  // ////////////////////////////////////////////
  TopBotton(icon: Icons.search,)
],),
          SizedBox(height: 20,),  

       allNotes.isEmpty ? Center(
                child: Text("No Notes Found",style: TextStyle(color: AppColors.whiteColor,fontSize: 25,fontWeight: FontWeight.bold),),
              ): Expanded(
          child: MasonryGridView.builder(
            gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:  2,
              
              ),
              
              itemCount: allNotes.length,
            itemBuilder: (context, index) {
              
              return  InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AllPageRoute.noteDetailsPage,
                   arguments: {
                    'id': allNotes[index][DBHelper.columnNoteId],
                    
                    'title': allNotes[index][DBHelper.columnNoteTitle],
                    'discription': allNotes[index][DBHelper.columnNoteDesc],
                    'time': allNotes[index][DBHelper.columnNoteCreatedAt],
                    
                    'isSelect': allNotes[index][DBHelper.columnNoteIsSelect],
    
                  }
                  
                  
                  );
                },
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.all(7),
                              // height: randomHeight.toDouble(),
                              width: double.infinity,
                      decoration: BoxDecoration(
                        color: rendomColor(),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.only(right: 15,left: 10,top: 10,bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                        Text(allNotes[index][DBHelper.columnNoteTitle],style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: AppColors.blackColor),),
                        SizedBox(height: 5,),
                        Text(allNotes[index][DBHelper.columnNoteCreatedAt],style: TextStyle(fontSize: 15,color: AppColors.blackColor.withOpacity(0.5),fontWeight: FontWeight.bold),)
                      ],),
                    ),
                    Positioned(
                      top: 8,
                      right: 6,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                      
                      InkWell(
                        onTap: (){
                          // toggleSelection(allNotes[index][DBHelper.columnNoteId]);
                          print("star click : ${allNotes[index][DBHelper.columnNoteIsSelect].runtimeType}");
                
                          
                        },
                        child: allNotes[index][DBHelper.columnNoteIsSelect] == 1 ? Icon(Icons.star,color: Colors.red,size: 18,) : Icon(Icons.star_border,color: AppColors.blackColor,size: 18,),
                      ),
                      IconButton(onPressed:  () {
                              print("delete");
                              dbHelpe!.deleteNote(allNotes[index][DBHelper.columnNoteId]);
                              getData();
                              
                            },
                            icon: Icon(Icons.delete,color: Colors.red,size: 18,))
                      
                      // SizedBox(
                        
                      //   height: 25,
                      //   width: 32,
                      //   child: PopupMenuButton(
                          
                      //     clipBehavior: Clip.none,
                          
                      //     padding: EdgeInsets.zero,
                      //     elevation: 0,
                      //     position: PopupMenuPosition.under,
                          
                      //     color: Colors.black12,
                      //     constraints: BoxConstraints.tightForFinite(height: 95,width: 40),
                      //     icon: Icon(Icons.more_vert,color: AppColors.blackColor,size: 20,),
                      //     itemBuilder: (context) =>[
                            
                      //     PopupMenuItem(child: InkWell(
                      //       onTap: () {
                      //         print("delete");
                      //         dbHelpe!.deleteNote(allNotes[index][DBHelper.columnNoteId]);
                      //         getData();
                      //         Navigator.pop(context);
                      //       },
                      //       child: Icon(Icons.delete,color: Colors.red,size: 18)),),
                      //     PopupMenuItem(child: InkWell(
                      //       onTap: () {
                      //         print("edit");
                      //         Navigator.pop(context);
                      //       },
                      //       child: Icon(Icons.edit,color: AppColors.whiteColor,size: 18)),),
                          
                        
                      //   ],),
                      // )
                     
                      // InkWell(
                      //   onTap: (){
                          
                      //   },
                      //   child: Icon(Icons.more_vert,color: AppColors.blackColor,size: 15,)),
                    ],),)
                  ],
                ),
              );
            },),
        )
        
        ],),
      ),),
    );
  }
}