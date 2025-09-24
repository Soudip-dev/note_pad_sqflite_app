import 'package:flutter/material.dart';
import 'package:notepad_app/sqlflite_database/db_handler.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List <Map<String, dynamic>> allNotes = [
  ];
  DBHelper ? dbHelpe;
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dbHelpe = DBHelper.instance;
    dbHelpe!.initDB();
    getData();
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
      floatingActionButton: FloatingActionButton(onPressed: (){
        dbHelpe!.insertNote(title: "Soudip", desc: "Samanta");
        getData();
      },
      child: Icon(Icons.add),
      
      
      ),
      body: SafeArea(child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: double.infinity,
        width: double.infinity,
        child: Column(children: [
          SizedBox(height: 20,),
           ...allNotes.map((ele){
            return ListTile(
              title: Text(ele[DBHelper.columnNoteTitle]),
              subtitle: Text(ele[DBHelper.columnNoteDesc]),
            );
           })
        ],),
      )),
    );
  }
}