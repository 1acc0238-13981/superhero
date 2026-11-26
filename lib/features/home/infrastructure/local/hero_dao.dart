import 'package:sqflite/sqlite_api.dart';
import 'package:superhero/features/home/infrastructure/local/app_database.dart';
import 'package:superhero/features/home/infrastructure/local/hero_entity.dart';

class HeroDao {
  final AppDatabase _database;

  const new({required this._database});

  Future<void> insertHero(HeroEntity hero) async {
    Database db = await _database.database;
    await db.insert(
      'heroes',
      hero.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<HeroEntity>> searchHeroes(String query) async {
    Database db = await _database.database;
    final List maps = await db.query(
      'heroes',
      where: 'name like ?',
      whereArgs: ['%$query%'],
    );

    return maps.map((map) => HeroEntity.fromMap(map)).toList();
  }
}
