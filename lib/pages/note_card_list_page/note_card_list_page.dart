import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:notepad_app/global_widgets/top_botton.dart';
import 'package:notepad_app/page_route/page_route.dart';
import 'package:notepad_app/pages/note_card_list_page/data/page_data.dart';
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
    setState(() {
      final index = noteCardList.indexWhere((element) => element["id"] == id);
      noteCardList[index]["isSelect"] = !noteCardList[index]["isSelect"];
      
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.pushNamed(context, AllPageRoute.addNotePage);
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

        Expanded(
          child: MasonryGridView.builder(
            gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:  2,
              
              ),
              
              itemCount: noteCardList.length,
            itemBuilder: (context, index) {
              // final int randomHeight = Random().nextInt(150) + 100;
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AllPageRoute.noteDetailsPage, arguments: {
                    "id": noteCardList[index]["id"],
    "containt":noteCardList[index]["containt"],
    "time":noteCardList[index]["time"],
    "isSelect":noteCardList[index]["isSelect"],
    "details":noteCardList[index]["details"],
                  });
                },
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.all(7),
                              // height: randomHeight.toDouble(),
                      decoration: BoxDecoration(
                        color: rendomColor(),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.only(right: 15,left: 10,top: 10,bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                        Text(noteCardList[index]["containt"],style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: AppColors.blackColor),),
                        SizedBox(height: 5,),
                        Text(noteCardList[index]["time"],style: TextStyle(fontSize: 15,color: AppColors.blackColor.withOpacity(0.5),fontWeight: FontWeight.bold),)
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
                          
                
                          toggleSelection(noteCardList[index]["id"]);
                        },
                        child: noteCardList[index]["isSelect"] ? Icon(Icons.star,color: Colors.red,size: 18,) : Icon(Icons.star_border,color: AppColors.blackColor,size: 18,),
                      ),
                      
                      SizedBox(
                        
                        height: 25,
                        width: 32,
                        child: PopupMenuButton(
                          
                          clipBehavior: Clip.none,
                          
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          position: PopupMenuPosition.under,
                          
                          color: Colors.black12,
                          constraints: BoxConstraints.tightForFinite(height: 95,width: 40),
                          icon: Icon(Icons.more_vert,color: AppColors.blackColor,size: 20,),
                          itemBuilder: (context) =>[
                            
                          PopupMenuItem(child: InkWell(
                            onTap: () {
                              print("delete");
                            },
                            child: Icon(Icons.delete,color: Colors.red,size: 18)),),
                          PopupMenuItem(child: InkWell(
                            onTap: () {
                              print("edit");
                            },
                            child: Icon(Icons.edit,color: AppColors.whiteColor,size: 18)),),
                          
                        
                        ],),
                      )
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