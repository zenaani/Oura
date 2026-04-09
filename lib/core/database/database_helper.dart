import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database_helper.g.dart';

class DatabaseHelper {
  static Future<Database> initDb() async {

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'oura_ecommerce.db');
    
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE categories(
            slug TEXT PRIMARY KEY,
            name TEXT,
            url TEXT
          )
        ''');


        await db.execute('''
          CREATE TABLE products(
            id INTEGER PRIMARY KEY,
            title TEXT,
            price REAL,
            description TEXT,
            category TEXT,
            thumbnail TEXT,
            discountPercentage REAL,
            rating REAL
          )
        ''');


        await db.execute('''
          CREATE TABLE cart_cache (
            userId INTEGER PRIMARY KEY,
            cart_data TEXT
        )
        ''');

        await db.execute('''
          CREATE TABLE profile_cache (
            id INTEGER PRIMARY KEY,
            profile_data TEXT
          )
        ''');
      },
    
    );
  }
}


@Riverpod(keepAlive: true)
Future<Database> database(Ref ref) async {
  return await DatabaseHelper.initDb();
}
