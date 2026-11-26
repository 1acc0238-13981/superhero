import 'package:superhero/features/home/domain/hero.dart';

abstract class HeroRepository {
  Future<List<Hero>> searchHeroes(String query);
}