import 'package:flutter/material.dart';
import 'package:notepad_app/pages/add_note_page/add_note_page.dart';
import 'package:notepad_app/pages/note_card_list_page/note_card_list_page.dart';
import 'package:notepad_app/pages/note_details_page/note_details_page.dart';

class AllPageRoute {
  static const String noteCardListPage = "/";
  static const String noteDetailsPage = "/noteDetailsPage";
  static const String addNotePage = "/addNotePage";


 static Map<String, WidgetBuilder> mRoutes = 
     {
      noteCardListPage: (context) => NoteCardListPage(),
      noteDetailsPage: (context) => NoteDetailsPage(),
      addNotePage: (context) => AddNotePage(),
      
    };
  
}



