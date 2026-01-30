import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:restaurant_submission/data/model/restaurant.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() {
    return _instance;
  }
  DatabaseHelper._internal();
  static const String _tableName = 'favorites';
  static const String _columnId = 'id';
  static const String _columnName = 'name';
  static const String _columnDescription = 'description';
  static const String _columnPictureId = 'pictureId';
  static const String _columnCity = 'city';
  static const String _columnRating = 'rating';
  late Database _database;
  Future<Database> get database async {
    _database = await _initDb();
    return _database;
  }

  Future<Database> _initDb() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'restaurant.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE $_tableName (
$_columnId TEXT PRIMARY KEY,
$_columnName TEXT NOT NULL,
$_columnDescription TEXT NOT NULL,
$_columnPictureId TEXT NOT NULL,
$_columnCity TEXT NOT NULL,
$_columnRating REAL NOT NULL
)
''');
      },
    );
  }

  Future<void> insertFavorite(Restaurant restaurant) async {
    final db = await database;
    await db.insert(_tableName, {
      _columnId: restaurant.id,
      _columnName: restaurant.name,
      _columnDescription: restaurant.description,
      _columnPictureId: restaurant.pictureId,
      _columnCity: restaurant.city,
      _columnRating: restaurant.rating,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeFavorite(String id) async {
    final db = await database;
    await db.delete(_tableName, where: '$_columnId = ?', whereArgs: [id]);
  }

  Future<List<Restaurant>> getFavorites() async {
    final db = await database;
    final result = await db.query(_tableName);
    return result
        .map(
          (json) => Restaurant(
            id: json[_columnId] as String,
            name: json[_columnName] as String,
            description: json[_columnDescription] as String,
            pictureId: json[_columnPictureId] as String,
            city: json[_columnCity] as String,
            rating: json[_columnRating] as double,
          ),
        )
        .toList();
  }

  Future<bool> isFavorite(String id) async {
    final db = await database;
    final result = await db.query(
      _tableName,
      where: '$_columnId = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }
}
