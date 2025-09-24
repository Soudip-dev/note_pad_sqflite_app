// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';

// class DBHelper {
//   static final DBHelper _instance = DBHelper._internal();
//   static Database? _database;

//   factory DBHelper() {
//     return _instance;
//   }

//   DBHelper._internal();

//   Future<Database> get database async {
//     if (_database != null) {
//       print("database not null: $_database");
//       return _database!;
//     }
//     _database = await _initDatabase();
//     print("database: $_database");
//     return _database!;
//   }

//   Future<Database> _initDatabase() async {
//     print("init Db...................");
//     String path = join(await getDatabasesPath(), 'notes_database.db');
//     print("path: $path");
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: _onCreate,
//     );
//   }

//   Future<void> _onCreate(Database db, int version) async {
//     print("onCreate hit");
//     await db.execute('''
//       CREATE TABLE notes(
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         title TEXT,
//         description TEXT,
//         isSelect BOOLEAN,
//         time TEXT
//       )
//     ''');
//   }
 
//   Future<int> insertNote(Map<String, dynamic> note) async {
//     print("insertNote hit");
//     print("note: $note");
//     Database db = await database;
//     return await db.insert('notes', note);
//   }

//   Future<List<Map<String, dynamic>>> getNotes() async {
//     Database db = await database;
//     return await db.query('notes');
//   }

//   Future<int> updateNote(Map<String, dynamic> note) async {
//     Database db = await database;
//     return await db.update(
//       'notes',
//       note,
//       where: 'id = ?',
//       whereArgs: [note['id']],
//     );
//   }

//   Future<int> deleteNote(int id) async {
//     Database db = await database;
//     return await db.delete(
//       'notes',
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
// }
